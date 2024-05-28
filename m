From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Tue, 28 May 2024 08:38:14 +0000
Message-ID: <313497.rc1616829071@nixpkgs.nixlore.dev>
In-Reply-To: <313497.patch.1923fac7d0f1@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev> <313497.patch.1923fac7d0f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#discussion_r1616829071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/nixos-option.sh b/pkgs/tools/nix/nixos-option/nixos-option.sh
> @@ -0,0 +1,47 @@
> [...]
> +    -r|--recursive)
> +      recursive=true
> +      shift
> +      ;;
> +
> +    -I)
> +      nix_args+=("$1" "$2")
> +      shift; shift

```suggestion
      shift 2
```
