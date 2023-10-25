From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 25 Oct 2023 18:59:25 +0000
Message-ID: <263375.rc1372200161@nixpkgs.nixlore.dev>
In-Reply-To: <263375.patch.1dd4d2283e09@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.patch.1dd4d2283e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1372200161
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/pqos-wrapper.nix b/nixos/modules/programs/pqos-wrapper.nix
> @@ -0,0 +1,29 @@
> [...]
> +        source = lib.getExe cfg.package;
> +        capabilities = "cap_sys_rawio=eip";
> +      };
> +    };
> +
> +  meta = with lib; {
> +    maintainers = with maintainers; [ lorenzleutgeb ];
> +  };

```suggestion
  meta.maintainers = with lib.maintainers; [ lorenzleutgeb ];
```
