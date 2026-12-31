{loadGrammar} = require('../utils/loadGrammar')
require('../utils/compatibleExpect')
{expect} = require('chai')

# PHPStan and Psalm PHPDoc syntax. Kept apart from php-spec.coffee, which is near the size where
# CoffeeScript's compiler runs out of call stack.
describe 'PHPDoc: PHPStan and Psalm syntax', ->
  grammar = null
  before( ->
    grammar = await loadGrammar('source.php')
  )

  it 'should tokenize variable names after the type', ->
    lines = grammar.tokenizeLines '''
      /**
      *@param int $id description
    '''

    expect(lines[1][1]).toEqual value: '@param', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'int', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][5]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][6]).toEqual value: 'id', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']
    expect(lines[1][7]).toEqual value: ' description', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']

    lines = grammar.tokenizeLines '''
      /**
      *@param int ...$ids
    '''

    expect(lines[1][1]).toEqual value: '@param', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'int', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][5]).toEqual value: '...', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.operator.variadic.php']
    expect(lines[1][6]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][7]).toEqual value: 'ids', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']

    lines = grammar.tokenizeLines '''
      /**
      *@param array &$out
    '''

    expect(lines[1][1]).toEqual value: '@param', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'array', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][5]).toEqual value: '&', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'storage.modifier.reference.php']
    expect(lines[1][6]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][7]).toEqual value: 'out', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']

  it 'should tokenize a variable name without a type', ->
    lines = grammar.tokenizeLines '''
      /**
      *@param $x description
    '''

    expect(lines[1][1]).toEqual value: '@param', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][4]).toEqual value: 'x', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']
    expect(lines[1][5]).toEqual value: ' description', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']

  it 'should tokenize $this as a type', ->
    lines = grammar.tokenizeLines '''
      /**
      *@return $this
    '''

    expect(lines[1][1]).toEqual value: '@return', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'variable.language.this.php', 'punctuation.definition.variable.php']
    expect(lines[1][4]).toEqual value: 'this', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'variable.language.this.php']

  it 'should tokenize unions with spaces', ->
    lines = grammar.tokenizeLines '''
      /**
      *@var string | null
    '''

    expect(lines[1][1]).toEqual value: '@var', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'string', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][5]).toEqual value: '|', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.delimiter.php']
    expect(lines[1][6]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][7]).toEqual value: 'null', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']

  it 'should tokenize generic types', ->
    lines = grammar.tokenizeLines '''
      /**
      *@param array<int, string> $map
    '''

    expect(lines[1][1]).toEqual value: '@param', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'array', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: '<', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.angle.phpdoc.php']
    expect(lines[1][5]).toEqual value: 'int', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][6]).toEqual value: ',', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.delimiter.php']
    expect(lines[1][7]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][8]).toEqual value: 'string', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][9]).toEqual value: '>', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.angle.phpdoc.php']
    expect(lines[1][10]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][11]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][12]).toEqual value: 'map', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']

    lines = grammar.tokenizeLines '''
      /**
      *@return list<array<string, mixed>>
    '''

    expect(lines[1][1]).toEqual value: '@return', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'list', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: '<', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.angle.phpdoc.php']
    expect(lines[1][5]).toEqual value: 'array', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][6]).toEqual value: '<', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.angle.phpdoc.php']
    expect(lines[1][7]).toEqual value: 'string', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][8]).toEqual value: ',', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.delimiter.php']
    expect(lines[1][9]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][10]).toEqual value: 'mixed', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][11]).toEqual value: '>', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.angle.phpdoc.php']
    expect(lines[1][12]).toEqual value: '>', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.angle.phpdoc.php']

    lines = grammar.tokenizeLines '''
      /**
      *@param int<0, max> $n
    '''

    expect(lines[1][1]).toEqual value: '@param', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'int', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: '<', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.angle.phpdoc.php']
    expect(lines[1][5]).toEqual value: '0', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'constant.numeric.decimal.php']
    expect(lines[1][6]).toEqual value: ',', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.delimiter.php']
    expect(lines[1][7]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][8]).toEqual value: 'max', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][9]).toEqual value: '>', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.angle.phpdoc.php']
    expect(lines[1][10]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][11]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][12]).toEqual value: 'n', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']

  it 'should tokenize hyphenated types', ->
    lines = grammar.tokenizeLines '''
      /**
      *@param class-string<T> $class
    '''

    expect(lines[1][1]).toEqual value: '@param', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'class-string', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: '<', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.angle.phpdoc.php']
    expect(lines[1][5]).toEqual value: 'T', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'support.class.php']
    expect(lines[1][6]).toEqual value: '>', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.angle.phpdoc.php']
    expect(lines[1][7]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][8]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][9]).toEqual value: 'class', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']

    lines = grammar.tokenizeLines '''
      /**
      *@param non-empty-string $name
    '''

    expect(lines[1][1]).toEqual value: '@param', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'non-empty-string', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][5]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][6]).toEqual value: 'name', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']

  it 'should tokenize array shapes', ->
    lines = grammar.tokenizeLines '''
      /**
      *@return array{postings: list<Job>, pages: int}
    '''

    expect(lines[1][1]).toEqual value: '@return', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'array', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: '{', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.curly.phpdoc.php']
    expect(lines[1][5]).toEqual value: 'postings', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'variable.other.property.php']
    expect(lines[1][6]).toEqual value: ':', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.key-value.phpdoc.php']
    expect(lines[1][7]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][8]).toEqual value: 'list', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][9]).toEqual value: '<', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.angle.phpdoc.php']
    expect(lines[1][10]).toEqual value: 'Job', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'support.class.php']
    expect(lines[1][11]).toEqual value: '>', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.angle.phpdoc.php']
    expect(lines[1][12]).toEqual value: ',', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.delimiter.php']
    expect(lines[1][13]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][14]).toEqual value: 'pages', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'variable.other.property.php']
    expect(lines[1][15]).toEqual value: ':', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.key-value.phpdoc.php']
    expect(lines[1][16]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][17]).toEqual value: 'int', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][18]).toEqual value: '}', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.curly.phpdoc.php']

    lines = grammar.tokenizeLines '''
      /**
      *@param array{a: int, 'b'?: string, 0: bool, ...} $x
    '''

    expect(lines[1][1]).toEqual value: '@param', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'array', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: '{', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.curly.phpdoc.php']
    expect(lines[1][5]).toEqual value: 'a', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'variable.other.property.php']
    expect(lines[1][6]).toEqual value: ':', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.key-value.phpdoc.php']
    expect(lines[1][7]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][8]).toEqual value: 'int', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][9]).toEqual value: ',', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.delimiter.php']
    expect(lines[1][10]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][11]).toEqual value: '\'b\'', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'string.quoted.single.php']
    expect(lines[1][12]).toEqual value: '?', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.operator.optional.phpdoc.php']
    expect(lines[1][13]).toEqual value: ':', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.key-value.phpdoc.php']
    expect(lines[1][14]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][15]).toEqual value: 'string', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][16]).toEqual value: ',', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.delimiter.php']
    expect(lines[1][17]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][18]).toEqual value: '0', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'constant.numeric.decimal.php']
    expect(lines[1][19]).toEqual value: ':', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.key-value.phpdoc.php']
    expect(lines[1][20]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][21]).toEqual value: 'bool', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][22]).toEqual value: ',', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.delimiter.php']
    expect(lines[1][23]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][24]).toEqual value: '...', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.operator.variadic.php']
    expect(lines[1][25]).toEqual value: '}', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.curly.phpdoc.php']
    expect(lines[1][26]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][27]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][28]).toEqual value: 'x', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']

    lines = grammar.tokenizeLines '''
      /**
      *@return list{int, string}
    '''

    expect(lines[1][1]).toEqual value: '@return', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'list', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: '{', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.curly.phpdoc.php']
    expect(lines[1][5]).toEqual value: 'int', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][6]).toEqual value: ',', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.delimiter.php']
    expect(lines[1][7]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][8]).toEqual value: 'string', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][9]).toEqual value: '}', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.curly.phpdoc.php']

  it 'should tokenize multi-line array shapes', ->
    lines = grammar.tokenizeLines '''
      /**
      *@return array{
      *    from: string,
      *    totals: array{cost: float},
      * }
      */
    '''

    expect(lines[1][1]).toEqual value: '@return', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'array', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: '{', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.curly.phpdoc.php']
    expect(lines[2][0]).toEqual value: '*', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[2][1]).toEqual value: '    ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[2][2]).toEqual value: 'from', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'variable.other.property.php']
    expect(lines[2][3]).toEqual value: ':', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.key-value.phpdoc.php']
    expect(lines[2][4]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[2][5]).toEqual value: 'string', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[2][6]).toEqual value: ',', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.delimiter.php']
    expect(lines[3][0]).toEqual value: '*', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[3][1]).toEqual value: '    ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[3][2]).toEqual value: 'totals', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'variable.other.property.php']
    expect(lines[3][3]).toEqual value: ':', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.key-value.phpdoc.php']
    expect(lines[3][4]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[3][5]).toEqual value: 'array', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[3][6]).toEqual value: '{', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.curly.phpdoc.php']
    expect(lines[3][7]).toEqual value: 'cost', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'variable.other.property.php']
    expect(lines[3][8]).toEqual value: ':', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.key-value.phpdoc.php']
    expect(lines[3][9]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[3][10]).toEqual value: 'float', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[3][11]).toEqual value: '}', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.curly.phpdoc.php']
    expect(lines[3][12]).toEqual value: ',', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.delimiter.php']
    expect(lines[4][0]).toEqual value: '*', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[4][1]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[4][2]).toEqual value: '}', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.curly.phpdoc.php']

  it 'should not end types at brackets inside string literals', ->
    lines = grammar.tokenizeLines '''
      /**
      *@param array{'}': int, '>': string} $x
    '''

    expect(lines[1][1]).toEqual value: '@param', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'array', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: '{', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.curly.phpdoc.php']
    expect(lines[1][5]).toEqual value: '\'}\'', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'string.quoted.single.php']
    expect(lines[1][6]).toEqual value: ':', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.key-value.phpdoc.php']
    expect(lines[1][7]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][8]).toEqual value: 'int', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][9]).toEqual value: ',', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.delimiter.php']
    expect(lines[1][10]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][11]).toEqual value: '\'>\'', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'string.quoted.single.php']
    expect(lines[1][12]).toEqual value: ':', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.key-value.phpdoc.php']
    expect(lines[1][13]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][14]).toEqual value: 'string', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][15]).toEqual value: '}', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.curly.phpdoc.php']
    expect(lines[1][16]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][17]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][18]).toEqual value: 'x', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']

    lines = grammar.tokenizeLines '''
      /**
      *@param ("<"|"{") $start
    '''

    expect(lines[1][1]).toEqual value: '@param', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: '(', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.round.phpdoc.php']
    expect(lines[1][4]).toEqual value: '"', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'string.quoted.double.php', 'punctuation.definition.string.begin.php']
    expect(lines[1][5]).toEqual value: '<', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'string.quoted.double.php']
    expect(lines[1][6]).toEqual value: '"', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'string.quoted.double.php', 'punctuation.definition.string.end.php']
    expect(lines[1][7]).toEqual value: '|', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.delimiter.php']
    expect(lines[1][8]).toEqual value: '"', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'string.quoted.double.php', 'punctuation.definition.string.begin.php']
    expect(lines[1][9]).toEqual value: '{', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'string.quoted.double.php']
    expect(lines[1][10]).toEqual value: '"', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'string.quoted.double.php', 'punctuation.definition.string.end.php']
    expect(lines[1][11]).toEqual value: ')', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.round.phpdoc.php']
    expect(lines[1][12]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][13]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][14]).toEqual value: 'start', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']

  it 'should tokenize callable types', ->
    lines = grammar.tokenizeLines '''
      /**
      *@param Closure(Response): ?string $next
    '''

    expect(lines[1][1]).toEqual value: '@param', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'Closure', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'support.class.php']
    expect(lines[1][4]).toEqual value: '(', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.parameters.begin.bracket.round.php']
    expect(lines[1][5]).toEqual value: 'Response', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'support.class.php']
    expect(lines[1][6]).toEqual value: ')', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.parameters.end.bracket.round.php']
    expect(lines[1][7]).toEqual value: ':', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.operator.return-value.php']
    expect(lines[1][8]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][9]).toEqual value: '?', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.operator.nullable-type.php']
    expect(lines[1][10]).toEqual value: 'string', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][11]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][12]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][13]).toEqual value: 'next', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']

    lines = grammar.tokenizeLines '''
      /**
      *@param callable(int=): void $tick
    '''

    expect(lines[1][1]).toEqual value: '@param', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'callable', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: '(', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.parameters.begin.bracket.round.php']
    expect(lines[1][5]).toEqual value: 'int', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][6]).toEqual value: '=', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.operator.optional.phpdoc.php']
    expect(lines[1][7]).toEqual value: ')', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.parameters.end.bracket.round.php']
    expect(lines[1][8]).toEqual value: ':', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.operator.return-value.php']
    expect(lines[1][9]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][10]).toEqual value: 'void', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][11]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][12]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][13]).toEqual value: 'tick', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']

    lines = grammar.tokenizeLines '''
      /**
      *@param (Closure(string $step): void)|null $progress
    '''

    expect(lines[1][1]).toEqual value: '@param', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: '(', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.round.phpdoc.php']
    expect(lines[1][4]).toEqual value: 'Closure', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'support.class.php']
    expect(lines[1][5]).toEqual value: '(', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.parameters.begin.bracket.round.php']
    expect(lines[1][6]).toEqual value: 'string', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][7]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][8]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][9]).toEqual value: 'step', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'variable.other.php']
    expect(lines[1][10]).toEqual value: ')', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.parameters.end.bracket.round.php']
    expect(lines[1][11]).toEqual value: ':', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.operator.return-value.php']
    expect(lines[1][12]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][13]).toEqual value: 'void', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][14]).toEqual value: ')', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.round.phpdoc.php']
    expect(lines[1][15]).toEqual value: '|', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.delimiter.php']
    expect(lines[1][16]).toEqual value: 'null', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][17]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][18]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][19]).toEqual value: 'progress', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']

    lines = grammar.tokenizeLines '''
      /**
      *@param callable(int) : void $cb
    '''

    expect(lines[1][1]).toEqual value: '@param', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'callable', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: '(', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.parameters.begin.bracket.round.php']
    expect(lines[1][5]).toEqual value: 'int', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][6]).toEqual value: ')', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.parameters.end.bracket.round.php']
    expect(lines[1][7]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][8]).toEqual value: ':', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.operator.return-value.php']
    expect(lines[1][9]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][10]).toEqual value: 'void', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][11]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][12]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][13]).toEqual value: 'cb', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']

  it 'should tokenize class constants and offset access', ->
    lines = grammar.tokenizeLines '''
      /**
      *@param Stage::* $stage
    '''

    expect(lines[1][1]).toEqual value: '@param', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'Stage', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'support.class.php']
    expect(lines[1][4]).toEqual value: '::', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.operator.class.php']
    expect(lines[1][5]).toEqual value: '*', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'constant.other.class.php']
    expect(lines[1][6]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][7]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][8]).toEqual value: 'stage', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']

    lines = grammar.tokenizeLines '''
      /**
      *@param key-of<self::MAP> $key
    '''

    expect(lines[1][1]).toEqual value: '@param', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'key-of', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: '<', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.angle.phpdoc.php']
    expect(lines[1][5]).toEqual value: 'self', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][6]).toEqual value: '::', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.operator.class.php']
    expect(lines[1][7]).toEqual value: 'MAP', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'constant.other.class.php']
    expect(lines[1][8]).toEqual value: '>', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.angle.phpdoc.php']
    expect(lines[1][9]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][10]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][11]).toEqual value: 'key', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']

    lines = grammar.tokenizeLines '''
      /**
      *@return T['id']
    '''

    expect(lines[1][1]).toEqual value: '@return', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'T', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'support.class.php']
    expect(lines[1][4]).toEqual value: '[', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.square.phpdoc.php']
    expect(lines[1][5]).toEqual value: '\'', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'string.quoted.single.php', 'punctuation.definition.string.begin.php']
    expect(lines[1][6]).toEqual value: 'id', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'string.quoted.single.php']
    expect(lines[1][7]).toEqual value: '\'', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'string.quoted.single.php', 'punctuation.definition.string.end.php']
    expect(lines[1][8]).toEqual value: ']', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.square.phpdoc.php']

  it 'should tokenize conditional types', ->
    lines = grammar.tokenizeLines '''
      /**
      *@return ($raw is true ? string : array)
    '''

    expect(lines[1][1]).toEqual value: '@return', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: '(', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.round.phpdoc.php']
    expect(lines[1][4]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][5]).toEqual value: 'raw', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'variable.other.php']
    expect(lines[1][6]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][7]).toEqual value: 'is', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.operator.type.php']
    expect(lines[1][8]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][9]).toEqual value: 'true', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][10]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][11]).toEqual value: '?', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.operator.ternary.php']
    expect(lines[1][12]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][13]).toEqual value: 'string', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][14]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][15]).toEqual value: ':', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.operator.ternary.php']
    expect(lines[1][16]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][17]).toEqual value: 'array', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][18]).toEqual value: ')', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.round.phpdoc.php']

    lines = grammar.tokenizeLines '''
      /**
      *@return ($x is int ? (A|B) : C)
    '''

    expect(lines[1][1]).toEqual value: '@return', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: '(', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.round.phpdoc.php']
    expect(lines[1][4]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][5]).toEqual value: 'x', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'variable.other.php']
    expect(lines[1][6]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][7]).toEqual value: 'is', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.operator.type.php']
    expect(lines[1][8]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][9]).toEqual value: 'int', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][10]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][11]).toEqual value: '?', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.operator.ternary.php']
    expect(lines[1][12]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][13]).toEqual value: '(', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.round.phpdoc.php']
    expect(lines[1][14]).toEqual value: 'A', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'support.class.php']
    expect(lines[1][15]).toEqual value: '|', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.delimiter.php']
    expect(lines[1][16]).toEqual value: 'B', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'support.class.php']
    expect(lines[1][17]).toEqual value: ')', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.round.phpdoc.php']
    expect(lines[1][18]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][19]).toEqual value: ':', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.operator.ternary.php']
    expect(lines[1][20]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][21]).toEqual value: 'C', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'support.class.php']
    expect(lines[1][22]).toEqual value: ')', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.round.phpdoc.php']

  it 'should tokenize @template tags', ->
    lines = grammar.tokenizeLines '''
      /**
      *@template T of object
    '''

    expect(lines[1][1]).toEqual value: '@template', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'T', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'entity.name.type.php']
    expect(lines[1][4]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][5]).toEqual value: 'of', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'storage.modifier.php']
    expect(lines[1][6]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][7]).toEqual value: 'object', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']

    lines = grammar.tokenizeLines '''
      /**
      *@template-covariant TValue
    '''

    expect(lines[1][1]).toEqual value: '@template-covariant', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'TValue', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'entity.name.type.php']

  it 'should tokenize type aliases', ->
    lines = grammar.tokenizeLines '''
      /**
      *@phpstan-type Skill = array{name: string}
    '''

    expect(lines[1][1]).toEqual value: '@phpstan-type', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'Skill', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'entity.name.type.php']
    expect(lines[1][4]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][5]).toEqual value: '=', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.operator.assignment.php']
    expect(lines[1][6]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][7]).toEqual value: 'array', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][8]).toEqual value: '{', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.curly.phpdoc.php']
    expect(lines[1][9]).toEqual value: 'name', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'variable.other.property.php']
    expect(lines[1][10]).toEqual value: ':', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.separator.key-value.phpdoc.php']
    expect(lines[1][11]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php']
    expect(lines[1][12]).toEqual value: 'string', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][13]).toEqual value: '}', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.curly.phpdoc.php']

    lines = grammar.tokenizeLines '''
      /**
      *@phpstan-import-type Task from \\App\\Activity as T2
    '''

    expect(lines[1][1]).toEqual value: '@phpstan-import-type', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'Task', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'entity.name.type.php']
    expect(lines[1][4]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][5]).toEqual value: 'from', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'storage.modifier.php']
    expect(lines[1][6]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][7]).toEqual value: '\\', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'support.other.namespace.php', 'punctuation.separator.inheritance.php']
    expect(lines[1][8]).toEqual value: 'App', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'support.other.namespace.php']
    expect(lines[1][9]).toEqual value: '\\', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'support.other.namespace.php', 'punctuation.separator.inheritance.php']
    expect(lines[1][10]).toEqual value: 'Activity', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'support.class.php']
    expect(lines[1][11]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][12]).toEqual value: 'as', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'storage.modifier.php']
    expect(lines[1][13]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][14]).toEqual value: 'T2', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'entity.name.type.php']

  it 'should tokenize PHPStan and Psalm tags with types', ->
    lines = grammar.tokenizeLines '''
      /**
      *@phpstan-return list<string>
    '''

    expect(lines[1][1]).toEqual value: '@phpstan-return', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'list', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: '<', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.angle.phpdoc.php']
    expect(lines[1][5]).toEqual value: 'string', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][6]).toEqual value: '>', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.angle.phpdoc.php']

    lines = grammar.tokenizeLines '''
      /**
      *@psalm-param non-empty-list<int> $ids
    '''

    expect(lines[1][1]).toEqual value: '@psalm-param', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'non-empty-list', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][4]).toEqual value: '<', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.angle.phpdoc.php']
    expect(lines[1][5]).toEqual value: 'int', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][6]).toEqual value: '>', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.angle.phpdoc.php']
    expect(lines[1][7]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][8]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][9]).toEqual value: 'ids', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']

    lines = grammar.tokenizeLines '''
      /**
      *@phpstan-assert !null $value
    '''

    expect(lines[1][1]).toEqual value: '@phpstan-assert', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: '!', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.operator.logical.php']
    expect(lines[1][4]).toEqual value: 'null', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][5]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][6]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][7]).toEqual value: 'value', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']

    lines = grammar.tokenizeLines '''
      /**
      *@extends Factory<User>
    '''

    expect(lines[1][1]).toEqual value: '@extends', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'Factory', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'support.class.php']
    expect(lines[1][4]).toEqual value: '<', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.begin.bracket.angle.phpdoc.php']
    expect(lines[1][5]).toEqual value: 'User', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'support.class.php']
    expect(lines[1][6]).toEqual value: '>', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'meta.other.type.phpdoc.php', 'punctuation.definition.type.end.bracket.angle.phpdoc.php']

  it 'should tokenize @method signatures', ->
    lines = grammar.tokenizeLines '''
      /**
      *@method static Builder<Job> query(int $limit = 10) description
    '''

    expect(lines[1][1]).toEqual value: '@method', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'static', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'storage.modifier.php']
    expect(lines[1][4]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][5]).toEqual value: 'Builder', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'support.class.php']
    expect(lines[1][6]).toEqual value: '<', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'punctuation.definition.type.begin.bracket.angle.phpdoc.php']
    expect(lines[1][7]).toEqual value: 'Job', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'support.class.php']
    expect(lines[1][8]).toEqual value: '>', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'punctuation.definition.type.end.bracket.angle.phpdoc.php']
    expect(lines[1][9]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][10]).toEqual value: 'query', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'entity.name.function.php']
    expect(lines[1][11]).toEqual value: '(', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'punctuation.definition.parameters.begin.bracket.round.php']
    expect(lines[1][12]).toEqual value: 'int', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.type.php']
    expect(lines[1][13]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][14]).toEqual value: '$', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(lines[1][15]).toEqual value: 'limit', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'variable.other.php']
    expect(lines[1][16]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][17]).toEqual value: '=', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.operator.assignment.php']
    expect(lines[1][18]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][19]).toEqual value: '10', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'constant.numeric.decimal.php']
    expect(lines[1][20]).toEqual value: ')', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'punctuation.definition.parameters.end.bracket.round.php']
    expect(lines[1][21]).toEqual value: ' description', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']

    lines = grammar.tokenizeLines '''
      /**
      *@method query()
    '''

    expect(lines[1][1]).toEqual value: '@method', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' ', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']
    expect(lines[1][3]).toEqual value: 'query', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'entity.name.function.php']
    expect(lines[1][4]).toEqual value: '(', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'punctuation.definition.parameters.begin.bracket.round.php']
    expect(lines[1][5]).toEqual value: ')', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'punctuation.definition.parameters.end.bracket.round.php']

  it 'should tokenize other tags as keywords, but not e-mail addresses', ->
    lines = grammar.tokenizeLines '''
      /**
      *@pure
    '''

    expect(lines[1][1]).toEqual value: '@pure', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']

    lines = grammar.tokenizeLines '''
      /**
      *@phpstan-ignore argument.type
    '''

    expect(lines[1][1]).toEqual value: '@phpstan-ignore', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'keyword.other.phpdoc.php']
    expect(lines[1][2]).toEqual value: ' argument.type', scopes: ['source.php', 'comment.block.documentation.phpdoc.php']

    lines = grammar.tokenizeLines '''
      /**
      * mail a@b.example
    '''


  it 'should end unclosed types at the end of the PHPDoc', ->
    {tokens} = grammar.tokenizeLine '/** @var array<int, string */ $a = 1;'

    expect(tokens[11]).toEqual value: '*/', scopes: ['source.php', 'comment.block.documentation.phpdoc.php', 'punctuation.definition.comment.php']
    expect(tokens[13]).toEqual value: '$', scopes: ['source.php', 'variable.other.php', 'punctuation.definition.variable.php']
    expect(tokens[14]).toEqual value: 'a', scopes: ['source.php', 'variable.other.php']
