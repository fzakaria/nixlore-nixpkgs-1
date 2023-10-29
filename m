From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: FreeCAD
Date: Sun, 29 Oct 2023 15:00:02 +0000
Message-ID: <263452.c1784137069@nixpkgs.nixlore.dev>
In-Reply-To: <263452@nixpkgs.nixlore.dev>
References: <263452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263452#issuecomment-1784137069
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've recently updated my flake and now I'm having trouble rebuilding my system due to the same error. I'm not entirely sure where it is coming from.
```
error:
       … while calling the 'head' builtin

         at /nix/store/35dcag44a0ymww0vy0s4jjgxwpv9g62d-source/lib/attrsets.nix:850:11:

          849|         || pred here (elemAt values 1) (head values) then
          850|           head values
             |           ^
          851|         else

       … while evaluating the attribute 'value'

         at /nix/store/35dcag44a0ymww0vy0s4jjgxwpv9g62d-source/lib/modules.nix:807:9:

          806|     in warnDeprecation opt //
          807|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          808|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: pyside2 not supported for interpreter python3.11
```
