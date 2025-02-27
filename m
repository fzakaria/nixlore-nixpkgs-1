From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpu-screen-recorder: 5.0.0 -> 5.2.0; gpu-screen-recorder-gtk: 5.1.2 -> 5.1.6
Date: Thu, 27 Feb 2025 13:08:12 +0000
Message-ID: <382624.rc1973550606@nixpkgs.nixlore.dev>
In-Reply-To: <382624.patch.5ff8eaba3642@nixpkgs.nixlore.dev>
References: <382624@nixpkgs.nixlore.dev> <382624.patch.5ff8eaba3642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382624#discussion_r1973550606
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
> @@ -23,11 +23,11 @@
> [...]
>    pname = "gpu-screen-recorder-gtk";
> -  version = "5.0.0";
> +  version = "5.1.4";
>  
>    src = fetchurl {
>      url = "https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.${finalAttrs.version}.tar.gz";
> -    hash = "sha256-uXbiuA1XPWZVwQGLh47rKzCZSEUEPWqYALqMuCGA7do=";
> +    hash = "sha256-a3L40ib+/5uAP2yCP7qXI0jmunIPRCM6sHYfrmvrbtA=";

```suggestion
    hash = "sha256-2+6uDRyVvo0HB27Vw0ub2qap1zJalxuMtvLsFetEOEw=";
```
