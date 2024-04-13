From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Sat, 13 Apr 2024 12:26:36 +0000
Message-ID: <288644.rc1563992955@nixpkgs.nixlore.dev>
In-Reply-To: <288644.rc1561298745@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.rc1561298745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1563992955
X-GitHub-Login: errnoh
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

fixed in latest commit
