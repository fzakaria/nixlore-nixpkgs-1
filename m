From: "timothyklim" <timothyklim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11.dc_535: 535.129.03
Date: Fri, 15 Dec 2023 08:41:55 +0000
Message-ID: <273876.rc1427704282@nixpkgs.nixlore.dev>
In-Reply-To: <273876.rc1427635944@nixpkgs.nixlore.dev>
References: <273876@nixpkgs.nixlore.dev> <273876.rc1427635944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273876#discussion_r1427704282
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -70,6 +71,7 @@ in {
>            NVSWITCH_FAILURE_MODE=0;
>            ABORT_CUDA_JOBS_ON_FM_EXIT=1;
>            TOPOLOGY_FILE_PATH=nvidia_x11.fabricmanager + "/share/nvidia-fabricmanager/nvidia/nvswitch";
> +          DATABASE_PATH=nvidia_x11.fabricmanager + "/share/nvidia-fabricmanager/nvidia/nvswitch";

> Example should be updated to match actual configuration

I cannot compile then, I tried before.
