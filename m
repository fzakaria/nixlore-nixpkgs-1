From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ninjabrain-bot: init at 1.5.1
Date: Sun, 21 Dec 2025 18:50:10 +0000
Message-ID: <342187.rc2638029772@nixpkgs.nixlore.dev>
In-Reply-To: <342187.patch.6dd1cec62bf1@nixpkgs.nixlore.dev>
References: <342187@nixpkgs.nixlore.dev> <342187.patch.6dd1cec62bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342187#discussion_r2638029772
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ninjabrain-bot/package.nix b/pkgs/by-name/ni/ninjabrain-bot/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  copyDesktopItems,
> +  fetchFromGitHub,
> +  jre ? pkgs.jre,
> +  lib,
> +  makeDesktopItem,
> +  makeWrapper,
> +  maven,
> +  pkgs,

Not sure what this is supposed to do, but this seems better?


```suggestion
  jre,
  lib,
  makeDesktopItem,
  makeWrapper,
  maven,
```
