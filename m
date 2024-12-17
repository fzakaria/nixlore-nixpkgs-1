From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nvidia: add nvidia_dc_565 drivers
Date: Tue, 17 Dec 2024 20:28:41 +0000
Message-ID: <363367.rc1889175525@nixpkgs.nixlore.dev>
In-Reply-To: <363367.patch.843f154ff160@nixpkgs.nixlore.dev>
References: <363367@nixpkgs.nixlore.dev> <363367.patch.843f154ff160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363367#discussion_r1889175525
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -100,20 +100,7 @@ rec {
>    };
>  
>    # data center driver compatible with current default cudaPackages
> -  dc = dc_520;
> -  dc_520 = generic rec {

Your release notes say 'has been deprecated' , but you've removed the driver entirely.
