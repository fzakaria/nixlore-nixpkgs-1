From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitile: init at 0.4.0
Date: Sat, 23 May 2026 17:17:37 +0000
Message-ID: <391979.rc3293218014@nixpkgs.nixlore.dev>
In-Reply-To: <391979.patch.14f8dfc87833@nixpkgs.nixlore.dev>
References: <391979@nixpkgs.nixlore.dev> <391979.patch.14f8dfc87833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391979#discussion_r3293218014
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitile/package.nix b/pkgs/by-name/gi/gitile/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  guile-git,
> +  guile-gnutls,
> +  guile-syntax-highlight,
> +  pkg-config,
> +}:
> +stdenv.mkDerivation {
> +  pname = "gitile";
> +  version = "0.4.0";

It would be nice to add a comment here where 0.4.0 is coming from. From what I see it should be `0.1.4-unstable...`
