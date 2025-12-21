From: "emiliobarradas" <emiliobarradas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ninjabrain-bot: init at 1.5.1
Date: Sun, 21 Dec 2025 06:13:15 +0000
Message-ID: <342187.rc2637605311@nixpkgs.nixlore.dev>
In-Reply-To: <342187.rc1885750851@nixpkgs.nixlore.dev>
References: <342187@nixpkgs.nixlore.dev> <342187.rc1885750851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342187#discussion_r2637605311
X-GitHub-Login: emiliobarradas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ninjabrain-bot/package.nix b/pkgs/by-name/ni/ninjabrain-bot/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  makeDesktopItem,
> +  makeWrapper,
> +  maven,
> +  pkgs,
> +}:
> +maven.buildMavenPackage rec {
> +  pname = "ninjabrain-bot";
> +  version = "1.4.3";

Updated
