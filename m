From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ps_mem: adopt, 3.13 -> 3.14, migrate to by-name
Date: Fri, 10 May 2024 03:32:39 +0000
Message-ID: <310491.rc1596210410@nixpkgs.nixlore.dev>
In-Reply-To: <310491.patch.dc2ed8cac406@nixpkgs.nixlore.dev>
References: <310491@nixpkgs.nixlore.dev> <310491.patch.dc2ed8cac406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310491#discussion_r1596210410
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/ps_mem/package.nix b/pkgs/by-name/ps/ps_mem/package.nix
> @@ -1,22 +1,26 @@
> [...]
> +  meta = {
>      description = "A utility to accurately report the in core memory usage for a program";
>      homepage = "https://github.com/pixelb/ps_mem";
> -    license = licenses.lgpl21;
> -    maintainers = [ ];
> -    platforms = platforms.linux;
> +    license = lib.licenses.lgpl21;
> +    maintainers = with lib.maintainers; [ sigmanicient ];

```suggestion
    maintainers = with lib.maintainers; [ sigmanificient ];
```
