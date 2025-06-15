From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antonio-font: init at unstable-2013-11-21
Date: Sun, 15 Jun 2025 06:11:02 +0000
Message-ID: <416598.rc2147452552@nixpkgs.nixlore.dev>
In-Reply-To: <416598.patch.875d01752204@nixpkgs.nixlore.dev>
References: <416598@nixpkgs.nixlore.dev> <416598.patch.875d01752204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416598#discussion_r2147452552
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antonio-font/package.nix b/pkgs/by-name/an/antonio-font/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "antonio";
> +  version = "0-unstable-2013-11-21";
> +
> +  src = fetchFromGitHub {

I’m not sure this adds anything meaningful, but making it Google Fonts-ready which we don’t care about & isn’t the original. I’d prefer to credit the original maker as the owner than `googlefonts`. A true adaptation would probably have a new name like how *Antonio* is based off *Anton*.
