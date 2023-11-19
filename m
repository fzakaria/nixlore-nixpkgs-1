From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Sun, 19 Nov 2023 10:05:29 +0000
Message-ID: <268378.rc1398369702@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1398360795@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1398360795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1398369702
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/comfyui/default.nix b/pkgs/applications/misc/comfyui/default.nix
> @@ -0,0 +1,93 @@
> +{ lib
> +, python311

according to [upstream docs](https://github.com/comfyanonymous/ComfyUI#manual-install-windows-linux), torch does not work on python 3.12 yet. Maybe there is a way we can tie the python version to the one supported by torch.
