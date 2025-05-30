From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: init mautrix-discord module
Date: Fri, 30 May 2025 14:24:41 +0000
Message-ID: <404871.c2922544173@nixpkgs.nixlore.dev>
In-Reply-To: <404871@nixpkgs.nixlore.dev>
References: <404871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404871#issuecomment-2922544173
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay in trying to fix that merge conflict my tests are no longer working?

```
error: cannot evaluate a function that has an argument without a value ('system')
       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/language/constructs.html#functions.
       at /home/misty/Documents/Projects/nixpkgs/nixos/tests/all-tests.nix:2:3:
            1| {
            2|   system,
             |   ^
            3|   pkgs,
```


EDIT: I'm an idiot and was running the complete wrong command
