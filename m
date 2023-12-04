From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openems: unstable-2020-02-15 -> 0.0.36
Date: Mon, 04 Dec 2023 02:24:21 +0000
Message-ID: <266961.rc1413302153@nixpkgs.nixlore.dev>
In-Reply-To: <266961.patch.d7632d8a73a2@nixpkgs.nixlore.dev>
References: <266961@nixpkgs.nixlore.dev> <266961.patch.d7632d8a73a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266961#discussion_r1413302153
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/csxcad/default.nix b/pkgs/applications/science/electronics/csxcad/default.nix
> @@ -13,13 +13,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "csxcad";
> -  version = "unstable-2022-05-18";
> +  version = "v0.6.3";

```suggestion
  version = "0.6.3";
```
