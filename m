From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnvme: apply ns scan payload alignment patch
Date: Fri, 08 Dec 2023 20:15:29 +0000
Message-ID: <272925.rc1420990101@nixpkgs.nixlore.dev>
In-Reply-To: <272925.rc1420934763@nixpkgs.nixlore.dev>
References: <272925@nixpkgs.nixlore.dev> <272925.rc1420934763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272925#discussion_r1420990101
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libnvme/default.nix b/pkgs/os-specific/linux/libnvme/default.nix
> @@ -35,6 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://github.com/linux-nvme/libnvme/commit/ff742e792725c316ba6de0800188bf36751bd1d1.patch";
>        hash = "sha256-IUjPUBmGQC4oAKFFlBrjonqD2YdyNPC9siK4t/t2slE=";
>      })
> +    # included in next release
> +    (fetchpatch {
> +      url = "https://github.com/linux-nvme/libnvme/pull/727.patch";
> +      hash = "sha256:0SrR1++QTXNq+X4YOpW3JzEjFdSSBdqPl/xI2zdcvTs=";

Functionally identical, but I changed it.
