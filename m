From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pollymc-unwrapped: init at 8.0
Date: Sun, 07 Jul 2024 09:13:06 +0000
Message-ID: <325215.rc1667645477@nixpkgs.nixlore.dev>
In-Reply-To: <325215.rc1667645249@nixpkgs.nixlore.dev>
References: <325215@nixpkgs.nixlore.dev> <325215.rc1667645249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325215#discussion_r1667645477
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pollymc-unwrapped/package.nix b/pkgs/by-name/po/pollymc-unwrapped/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +) "gamemodeSupport is only available on Linux.";
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pollymc-unwrapped";
> +  version = "8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "PollyMC";

seems like :D
