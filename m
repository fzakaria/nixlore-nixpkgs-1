From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Wed, 03 Sep 2025 15:10:03 +0000
Message-ID: <382756.rc2319293109@nixpkgs.nixlore.dev>
In-Reply-To: <382756.rc2319117709@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.rc2319117709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r2319293109
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/intel-npu.nix b/nixos/modules/hardware/cpu/intel-npu.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +    hardware.firmware = [ pkgs.intel-npu-driver.firmware ];
> +    hardware.graphics.extraPackages = [ pkgs.intel-npu-driver ];
> +    environment.systemPackages = [
> +      pkgs.intel-npu-driver.validation
> +      pkgs.level-zero
> +    ];
> +  };

applied.
