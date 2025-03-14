From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: redocly: provide completions
Date: Fri, 14 Mar 2025 08:52:03 +0000
Message-ID: <389761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389761
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

redocly can generate completions apparently so it would be nice to have them:
```
$ redocly --help                                                          
cli.js <command>
Commands:
  cli.js stats [api]          Show statistics for an API description.
  cli.js split [api]          Split an API description into a multi-file
                              structure.
  cli.js join [apis...]       Join multiple API descriptions into one
                              [experimental].
...
  cli.js completion           Generate autocomplete script for `redocly`
                              command.
```
Also the help prints `cli.js` instead of `redocly`, maybe because of nix wrapping ?

cc maintainer @szlend

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389761
