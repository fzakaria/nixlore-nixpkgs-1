From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: move TOPOLOGY_FILE_PATH and DATABASE_PATH into nvidia-fabricmanager service definition
Date: Thu, 27 Jun 2024 16:00:34 +0000
Message-ID: <320830.rc1657401419@nixpkgs.nixlore.dev>
In-Reply-To: <320830.rc1657393679@nixpkgs.nixlore.dev>
References: <320830@nixpkgs.nixlore.dev> <320830.rc1657393679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320830#discussion_r1657401419
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -46,8 +46,6 @@ in
>            TRUNK_LINK_FAILURE_MODE = 0;
>            NVSWITCH_FAILURE_MODE = 0;
>            ABORT_CUDA_JOBS_ON_FM_EXIT = 1;
> -          TOPOLOGY_FILE_PATH = "${nvidia_x11.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";
> -          DATABASE_PATH = "${nvidia_x11.fabricmanager}/share/nvidia-fabricmanager/nvidia/nvswitch";

https://docs.nvidia.com/datacenter/tesla/pdf/fabric-manager-user-guide.pdf

That diagram suggests that it is, sadly, but I don't know for sure.
