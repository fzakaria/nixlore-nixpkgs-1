From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Wed, 19 Feb 2025 20:49:08 +0000
Message-ID: <382756.rc1962353803@nixpkgs.nixlore.dev>
In-Reply-To: <382756.patch.9486d5ee384e@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.patch.9486d5ee384e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r1962353803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/intel-npu.nix b/nixos/modules/hardware/cpu/intel-npu.nix
> @@ -0,0 +1,26 @@
> [...]
> +      description = ''
> +        Load the Intel NPU(Neural Processing Unit) firmware for linux intel_vpu module.
> +      '';
> +    };
> +
> +  };
> +
> +  ###### implementation

```suggestion
```
