From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labwc-menu-generator: init at unstable-2023-10-31
Date: Fri, 05 Jan 2024 15:20:32 +0000
Message-ID: <278491.rc1443002841@nixpkgs.nixlore.dev>
In-Reply-To: <278491.patch.5505adb76885@nixpkgs.nixlore.dev>
References: <278491@nixpkgs.nixlore.dev> <278491.patch.5505adb76885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278491#discussion_r1443002841
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labwc-menu-generator/package.nix b/pkgs/by-name/la/labwc-menu-generator/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "labwc-menu-generator";
> +  version = "unstable-2023-10-31";
> +
> +  src = fetchFromGitHub {
> +    owner = "labwc";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "labwc-menu-generator";
```

https://github.com/NixOS/nixpkgs/issues/277994
