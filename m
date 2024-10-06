From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Sun, 06 Oct 2024 01:17:56 +0000
Message-ID: <339874.rc1788793981@nixpkgs.nixlore.dev>
In-Reply-To: <339874.rc1788783193@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev> <339874.rc1788783193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#discussion_r1788793981
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
> @@ -1,34 +1,37 @@
> [...]
>  
>    # Snapshot tarballs use the following versioning format:
>    # printf "r%s.%s\n" "$(git rev-list --count HEAD)" "$(git rev-parse --short HEAD)"
>    src = fetchurl {
> -    url = "https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.r311.c611c51.tar.gz";
> -    hash = "sha256-86EdmeZ2dlffSfJOrTVGPtYyL3j6DmCQIALX2rpeS1Y=";
> +    url = "https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.r374.4f267e6.tar.gz";
> +    hash = "sha256-6LKrNb3ncfQNU23H47V/IlJi6xbynoFV8VKHfTo/mmc=";

The tagged releases can now be accessed as tar.gz files by replacing the r374.4f267e6 part with the tag name. For example https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.4.1.11.tar.gz
