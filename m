From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipu6: update packages
Date: Fri, 11 Oct 2024 13:55:19 +0000
Message-ID: <347918.rc1796997433@nixpkgs.nixlore.dev>
In-Reply-To: <347918.patch.f53387e15a15@nixpkgs.nixlore.dev>
References: <347918@nixpkgs.nixlore.dev> <347918.patch.f53387e15a15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347918#discussion_r1796997433
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/webcam/ipu6.nix b/nixos/modules/hardware/video/webcam/ipu6.nix
> @@ -27,8 +27,7 @@ in
>    config = mkIf cfg.enable {
>  
>      # Module is upstream as of 6.10

…then this comment isn't accurate anymore.
