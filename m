From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindiff: init at 8
Date: Sun, 15 Dec 2024 19:39:39 +0000
Message-ID: <359126.rc1885826949@nixpkgs.nixlore.dev>
In-Reply-To: <359126.patch.1656872d6225@nixpkgs.nixlore.dev>
References: <359126@nixpkgs.nixlore.dev> <359126.patch.1656872d6225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359126#discussion_r1885826949
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bindiff/package.nix b/pkgs/by-name/bi/bindiff/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    desktopName = "BinDiff";
> +    genericName = "BinDiff";
> +    categories = [ "Development" ];
> +    icon = "com-google-security-zynamics-bindiff";
> +  };
> +  pkg = stdenv.mkDerivation {
> +    src = fetchurl {
> +      url = "https://github.com/google/bindiff/releases/download/v8/bindiff_8_amd64.deb";

The url should depend on the `version`, too.
