From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [Backport release-24.11] workflows/eval: Request reviews from changed package maintainers
Date: Fri, 03 Jan 2025 20:44:01 +0000
Message-ID: <370709.c2569792481@nixpkgs.nixlore.dev>
In-Reply-To: <370709@nixpkgs.nixlore.dev>
References: <370709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370709#issuecomment-2569792481
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We get this in "Eval / Process":

```
error: cannot evaluate a function that has an argument without a value ('touchedFilesJson')
       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/language/constructs.html#functions.
       at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/ci/eval/compare/default.nix:11:3:
           10|   afterResultDir,
           11|   touchedFilesJson,
             |   ^
           12| }:
```

Do we need to backport something else as well?
