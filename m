From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyclonedds-cxx: init at v0.10.4
Date: Wed, 03 Apr 2024 12:03:49 +0000
Message-ID: <263036.rc1549600332@nixpkgs.nixlore.dev>
In-Reply-To: <263036.patch.edbe783b175b@nixpkgs.nixlore.dev>
References: <263036@nixpkgs.nixlore.dev> <263036.patch.edbe783b175b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263036#discussion_r1549600332
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyclonedds-cxx/package.nix b/pkgs/by-name/cy/cyclonedds-cxx/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  buildInputs = [ cyclonedds ];
> +
> +  meta = with lib;
> +    {
> +      description = "C++ binding for Eclipse Cyclone DDS";
> +      homepage = "https://cyclonedds.io/";
> +      license = with licenses; [ epl20 ];

As I see it you should also include the Apache2 license mentioned in their readme. (:
