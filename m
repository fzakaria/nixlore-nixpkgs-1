From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Thu, 11 Apr 2024 16:25:18 +0000
Message-ID: <288644.rc1561298745@nixpkgs.nixlore.dev>
In-Reply-To: <288644.patch.9f27b3505322@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.patch.9f27b3505322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1561298745
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zluda/package.nix b/pkgs/by-name/zl/zluda/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    description = "ZLUDA - CUDA on Intel GPUs";
> +    homepage = "https://github.com/vosen/ZLUDA";
> +    license = licenses.mit;
> +    maintainers = [
> +      lib.maintainers.errnoh
> +    ];
> +  };
> +}

Nit: Please use one style, not a mix of two. 

```suggestion
  meta = {
    description = "ZLUDA - CUDA on Intel GPUs";
    homepage = "https://github.com/vosen/ZLUDA";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      errnoh
    ];
  };
}
```
