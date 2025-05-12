From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] tree-sitter-grammars: update all
Date: Mon, 12 May 2025 22:34:11 +0000
Message-ID: <402457.c2874351127@nixpkgs.nixlore.dev>
In-Reply-To: <402457@nixpkgs.nixlore.dev>
References: <402457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402457#issuecomment-2874351127
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are version mismatches in some of the python tree sitter grammars, it seems:

```
python-tree-sitter-comment> =================================== FAILURES ===================================                                                   
python-tree-sitter-comment> ________________________________ test_language _________________________________                                                     
python-tree-sitter-comment>                                                           
python-tree-sitter-comment>     def test_language():                                  
python-tree-sitter-comment>       lang = Language(language())                         
python-tree-sitter-comment>       assert lang is not None                             
python-tree-sitter-comment>       parser = Parser()                                   
python-tree-sitter-comment> >     parser.language = lang                              
python-tree-sitter-comment> E     ValueError: Incompatible Language version 15. Must be between 13 and 14      
```
