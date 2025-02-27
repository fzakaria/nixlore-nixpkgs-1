From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpu-screen-recorder: 5.0.0 -> 5.2.0; gpu-screen-recorder-gtk: 5.1.2 -> 5.1.6
Date: Thu, 27 Feb 2025 13:06:56 +0000
Message-ID: <382624.rc1973548627@nixpkgs.nixlore.dev>
In-Reply-To: <382624.patch.24237d1161d8@nixpkgs.nixlore.dev>
References: <382624@nixpkgs.nixlore.dev> <382624.patch.24237d1161d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382624#discussion_r1973548627
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/default.nix b/pkgs/applications/video/gpu-screen-recorder/default.nix
> @@ -26,11 +26,11 @@
> [...]
>    pname = "gpu-screen-recorder";
> -  version = "5.0.0";
> +  version = "5.1.1";
>  
>    src = fetchurl {
>      url = "https://dec05eba.com/snapshot/gpu-screen-recorder.git.${finalAttrs.version}.tar.gz";
> -    hash = "sha256-w1dtFLSY71UileoF4b1QLKIHYWPE5c2KmsHyRPtn+sA=";
> +    hash = "sha256-k6sUWQo7aS02D07dcYkGX8NucKcfOKC2S+aCg2gGsWc=";

```suggestion
    hash = "sha256-GksUkyw8BOxLKrBD7q9rcs7IhvoujioFBJkma2vESdw=";
```
