From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Sun, 06 Oct 2024 01:42:43 +0000
Message-ID: <339874.rc1788804079@nixpkgs.nixlore.dev>
In-Reply-To: <339874.patch.04a6068c182c@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev> <339874.patch.04a6068c182c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#discussion_r1788804079
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
> @@ -1,34 +1,37 @@
> [...]
>  
>  stdenv.mkDerivation {
>    pname = "gpu-screen-recorder-gtk";
> -  version = "unstable-2024-07-05";
> +  version = "unstable-2024-09-02";
>  
>    # Snapshot tarballs use the following versioning format:
>    # printf "r%s.%s\n" "$(git rev-list --count HEAD)" "$(git rev-parse --short HEAD)"

```suggestion

```
