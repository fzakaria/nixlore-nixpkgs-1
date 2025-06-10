From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats: deprecate accidental `lib.types` aliases
Date: Tue, 10 Jun 2025 20:40:03 +0000
Message-ID: <415666.c2960527971@nixpkgs.nixlore.dev>
In-Reply-To: <415666@nixpkgs.nixlore.dev>
References: <415666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415666#issuecomment-2960527971
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looking at #166044, `javaProperties` is intentional.
> 
> No, no, these are the ones that **are** used, not the ones that **aren't** used. Apologies for the confusion.

Gotcha. In that case I think this PR covers them all:

```
nix-repl> builtins.removeAttrs fmt (builtins.attrNames used)
{ }
```
