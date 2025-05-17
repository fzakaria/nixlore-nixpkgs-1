From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tkey-verification: init at 1.0.0
Date: Sat, 17 May 2025 19:49:31 +0000
Message-ID: <408049.rc2094197386@nixpkgs.nixlore.dev>
In-Reply-To: <408049.patch.6c978399dbb1@nixpkgs.nixlore.dev>
References: <408049@nixpkgs.nixlore.dev> <408049.patch.6c978399dbb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408049#discussion_r2094197386
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tk/tkey-verification/package.nix b/pkgs/by-name/tk/tkey-verification/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  subPackages = [
> +    "cmd/tkey-verification"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Vendor signing and user verification of TKey genuineness";
> +    homepage = "https://tillitis.se/app/tkey-device-verification/";

add downloadPage to github repo, please
