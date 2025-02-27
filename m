From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpu-screen-recorder: 5.0.0 -> 5.2.0; gpu-screen-recorder-gtk: 5.1.2 -> 5.1.6
Date: Thu, 27 Feb 2025 13:07:20 +0000
Message-ID: <382624.rc1973549279@nixpkgs.nixlore.dev>
In-Reply-To: <382624.patch.5ff8eaba3642@nixpkgs.nixlore.dev>
References: <382624@nixpkgs.nixlore.dev> <382624.patch.5ff8eaba3642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382624#discussion_r1973549279
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
> @@ -23,11 +23,11 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "gpu-screen-recorder-gtk";
> -  version = "5.0.0";
> +  version = "5.1.4";

```suggestion
  version = "5.1.5";
```
