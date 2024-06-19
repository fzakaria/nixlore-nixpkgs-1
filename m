From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libimobiledevice: 1.3.0-date=2023-04-30 -> 1.3.0-unstable-2024-05-20, libimobiledevice-glue: 1.2.0 -> 1.3.0
Date: Wed, 19 Jun 2024 14:28:56 +0000
Message-ID: <320999.rc1646307514@nixpkgs.nixlore.dev>
In-Reply-To: <320999.patch.9957993a93e2@nixpkgs.nixlore.dev>
References: <320999@nixpkgs.nixlore.dev> <320999.patch.9957993a93e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320999#discussion_r1646307514
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libimobiledevice/default.nix b/pkgs/development/libraries/libimobiledevice/default.nix
> @@ -16,25 +16,18 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libimobiledevice";
> -  version = "1.3.0+date=2023-04-30";
> +  version = "1.3.0+date=2024-06-19";

```suggestion
  version = "1.3.0-unstable-2024-06-19";
```
