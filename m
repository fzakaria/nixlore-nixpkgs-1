From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ytermusic: fix build
Date: Fri, 14 Feb 2025 13:23:34 +0000
Message-ID: <379621.c2659330406@nixpkgs.nixlore.dev>
In-Reply-To: <379621@nixpkgs.nixlore.dev>
References: <379621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379621#issuecomment-2659330406
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@donovanglover Hi I'm not in the organization. Not sure how to get added, I'm in contributors.

Couldn't get this to build though.

```
❯ nix build .#ytermusic
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /nix/store/8sf1hs2wl24rg7zyxmjc0jg4zmym8way-source/lib/customisation.nix:306:7:
          305|     if missingArgs == { } then
          306|       makeOverridable f allArgs
             |       ^
          307|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating a branch condition
         at /nix/store/8sf1hs2wl24rg7zyxmjc0jg4zmym8way-source/lib/customisation.nix:173:7:
          172|       in
          173|       if isAttrs result then
             |       ^
          174|         result

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: cargoHash, cargoVendorDir, cargoDeps, or cargoLock must be set
```
