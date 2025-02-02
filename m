From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valhalla: 3.4.0 -> 3.5.1
Date: Sun, 02 Feb 2025 13:43:31 +0000
Message-ID: <375449.rc1938495602@nixpkgs.nixlore.dev>
In-Reply-To: <375449.patch.afc3d4a3d324@nixpkgs.nixlore.dev>
References: <375449@nixpkgs.nixlore.dev> <375449.patch.afc3d4a3d324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375449#discussion_r1938495602
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/valhalla/default.nix b/pkgs/development/libraries/valhalla/default.nix
> @@ -21,35 +23,21 @@
> [...]
>    pname = "valhalla";
> -  version = "3.4.0";
> +  version = "3.5.1";
>  
>    src = fetchFromGitHub {
>      owner = "valhalla";
>      repo = "valhalla";
>      rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
