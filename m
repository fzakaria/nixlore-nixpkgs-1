From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: py-tree-sitter-languages
Date: Thu, 27 Jun 2024 17:16:38 +0000
Message-ID: <322746.c2195251092@nixpkgs.nixlore.dev>
In-Reply-To: <322746@nixpkgs.nixlore.dev>
References: <322746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322746#issuecomment-2195251092
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean exactly by the tree-sitter CLI?

The tree-sitter package comes with a CLI binary:
```
❯ ns -p tree-sitter

[nix-shell:~/dev/SWE-agent]$ tree-sitter --help
tree-sitter 0.20.8
Max Brunsfeld <maxbrunsfeld@gmail.com>
Generates and tests parsers

USAGE:
    tree-sitter <SUBCOMMAND>

FLAGS:
    -h, --help       Prints help information
    -V, --version    Prints version information

SUBCOMMANDS:
    init-config       Generate a default config file
    generate          Generate a parser
    parse             Parse files
    query             Search files using a syntax tree query
    tags              Generate a list of tags
    test              Run a parser's tests
    highlight         Highlight a file
    build-wasm        Compile a parser to WASM
    playground        Start local playground for a parser in the browser
    dump-languages    Print info about all known language parsers

[nix-shell:~/dev/SWE-agent]$ 
```
> Finally I hear a good reason to package this python package :)

😎
