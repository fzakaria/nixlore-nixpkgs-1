From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: move note on configuring Nixpkgs in NixOS to the NixOS manual
Date: Wed, 17 Apr 2024 12:00:11 +0000
Message-ID: <304307.rc1568727580@nixpkgs.nixlore.dev>
In-Reply-To: <304307.patch.fda53990d6a9@nixpkgs.nixlore.dev>
References: <304307@nixpkgs.nixlore.dev> <304307.patch.fda53990d6a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304307#discussion_r1568727580
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -10,19 +11,11 @@ Nix comes with certain defaults about what packages can and cannot be installed,
> [...]
> -{
> -  nixpkgs.config = {
> -    allowUnfree = true;
> -  };
> -}
> -```
>  
>  However, this does not allow unfree software for individual users. Their configurations are managed separately.

This line should also be removed, it was part of the explanation for the configuration you removed.
