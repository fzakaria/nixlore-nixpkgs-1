From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Tue, 02 Jul 2024 20:00:27 +0000
Message-ID: <324127.rc1663091978@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1663091978
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +
> +      cp -r build $out
> +
> +      runHook postInstall
> +    '';
> +  };
> +
> +  python = python3;

```suggestion
```
Normally we'd just use `python3` directly, we don't support python2 stuff anyway
