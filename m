From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How do I add a new tree sitter grammar
Date: Sun, 22 Sep 2024 18:18:47 +0000
Message-ID: <343758.c2366902062@nixpkgs.nixlore.dev>
In-Reply-To: <343758@nixpkgs.nixlore.dev>
References: <343758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343758#issuecomment-2366902062
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would love to, the issue is I myself don't yet understand how one would
add a new grammar thats say not on Github/Gitlab or is on a personal git
instance, etc.

On Sun, Sep 22, 2024 at 12:51 PM Matthieu Coudron ***@***.***>
wrote:

> Would be cool to have more doc on tree-sitter. Would you mind adding a
> section in e.g., doc/packages/tree-sitter.section.md (create it).
> According to
> https://github.com/NixOS/nixpkgs/blob/944b2aea7f0a2d7c79f72468106bc5510cbf5101/pkgs/development/tools/parsing/tree-sitter/default.nix#L27
> you can
>
>    1. update pkgs/development/tools/parsing/tree-sitter/update.nix
>    2. run nix-build -A tree-sitter.updater.update-all-grammars
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/343758#issuecomment-2366893419>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABWJLT2ESNDW55YGHYPRN3DZX37THAVCNFSM6AAAAABOUWFHBCVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDGNRWHA4TGNBRHE>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>

--
Soham Gumaste
***@***.***
