From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmus: 2.10.0 -> 2.10.0-unstable-2023-11-05
Date: Thu, 07 Mar 2024 20:40:18 +0000
Message-ID: <293469.rc1516792916@nixpkgs.nixlore.dev>
In-Reply-To: <293469.patch.309c90768c1c@nixpkgs.nixlore.dev>
References: <293469@nixpkgs.nixlore.dev> <293469.patch.309c90768c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293469#discussion_r1516792916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cmus/default.nix b/pkgs/applications/audio/cmus/default.nix
> @@ -92,31 +92,15 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "cmus";
> -  version = "2.10.0";
> +  version = "master-2023-11-05";

```suggestion
  version = "2.10.0-unstable-2023-11-05";
```
see the contributing guide on the version attr
