From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 25 Oct 2023 18:56:03 +0000
Message-ID: <263375.rc1372195985@nixpkgs.nixlore.dev>
In-Reply-To: <263375.patch.88d736df69da@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.patch.88d736df69da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1372195985
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/benchexec.nix b/nixos/modules/programs/benchexec.nix
> @@ -0,0 +1,59 @@
> [...]
> +      cpu-energy-meter.enable = lib.mkDefault true;
> +      pqos-wrapper.enable = lib.mkDefault true;
> +    };
> +  };
> +
> +  meta = with lib; {
> +    maintainers = with maintainers; [ lorenzleutgeb ];
> +  };

```suggestion
  meta.maintainers = with lib.maintainers; [ lorenzleutgeb ];
```
