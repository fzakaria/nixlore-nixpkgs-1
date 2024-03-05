From: "grahamnorris" <grahamnorris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashgbx: init at 3.37
Date: Tue, 05 Mar 2024 08:34:42 +0000
Message-ID: <291763.rc1512346000@nixpkgs.nixlore.dev>
In-Reply-To: <291763.rc1511949616@nixpkgs.nixlore.dev>
References: <291763@nixpkgs.nixlore.dev> <291763.rc1511949616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291763#discussion_r1512346000
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashgbx/package.nix b/pkgs/by-name/fl/flashgbx/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pname = "flashgbx";
> +  version = "3.36";
> +
> +  src = fetchFromGitHub {
> +    repo = "FlashGBX";
> +    owner = "lesserkuma";
> +    rev = version;
> +    sha256 = "sha256-MbeQKdmAGt4bTSleU1Dlve7fLDfldS2gIYUCIbgDAk4=";

Okay, I'm happy to use the preferred nomenclature.
