From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 00:58:07 +0000
Message-ID: <272380.rc1428621896@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.d895bc0049f0@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.d895bc0049f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428621896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/jadx/default.nix b/pkgs/tools/security/jadx/default.nix
> @@ -16,97 +15,30 @@ let
>    pname = "jadx";
>    version = "1.4.7";
>  
> +in stdenv.mkDerivation (finalAttrs: {
> +  inherit pname version;

```suggestion
in stdenv.mkDerivation (finalAttrs: {
  pname = "jadx";
  version = "1.4.7";
```

nit
