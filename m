From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tkey-verification: init at 1.0.0
Date: Fri, 09 Jan 2026 08:41:39 +0000
Message-ID: <408049.rc2675327382@nixpkgs.nixlore.dev>
In-Reply-To: <408049.patch.6c978399dbb1@nixpkgs.nixlore.dev>
References: <408049@nixpkgs.nixlore.dev> <408049.patch.6c978399dbb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408049#discussion_r2675327382
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tk/tkey-verification/package.nix b/pkgs/by-name/tk/tkey-verification/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  subPackages = [
> +    "cmd/tkey-verification"
> +  ];
> +
> +  meta = {
> +    description = "Vendor signing and user verification of TKey genuineness";
> +    homepage = "https://tillitis.se/app/tkey-device-verification/";
> +    downloadPage = "https://github.com/tillitis/tkey-verification/releases";

It'd be nice to add a `meta.changelog =` entry as well, as this will be used by automatic updates to provide a link.
