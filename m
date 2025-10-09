From: "mobid" <mobid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] g-golf: init at 0.8.5
Date: Thu, 09 Oct 2025 17:07:07 +0000
Message-ID: <410234.rc2417413366@nixpkgs.nixlore.dev>
In-Reply-To: <410234.rc2416333448@nixpkgs.nixlore.dev>
References: <410234@nixpkgs.nixlore.dev> <410234.rc2416333448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410234#discussion_r2417413366
X-GitHub-Login: mobid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/g-/g-golf/package.nix b/pkgs/by-name/g-/g-golf/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  doCheck = true;
> +  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    libtool
> +    gnumake
> +    gcc

Thanks. Fixed.
