From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powermode-indicator: init at unstable-2024-07-13
Date: Tue, 01 Oct 2024 20:40:20 +0000
Message-ID: <342080.rc1783507380@nixpkgs.nixlore.dev>
In-Reply-To: <342080.rc1783490200@nixpkgs.nixlore.dev>
References: <342080@nixpkgs.nixlore.dev> <342080.rc1783490200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342080#discussion_r1783507380
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powermode-indicator/package.nix b/pkgs/by-name/po/powermode-indicator/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pkg-config,
> +  gtkmm3,
> +  glibmm,
> +  libappindicator,
> +}:
> +stdenv.mkDerivation {
> +  pname = "powermode-indicator";
> +  version = "unstable-2024-07-13";

fixed
