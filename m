From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Fri, 06 Dec 2024 16:02:09 +0000
Message-ID: <361573.rc1873574735@nixpkgs.nixlore.dev>
In-Reply-To: <361573.rc1872278605@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev> <361573.rc1872278605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#discussion_r1873574735
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
> @@ -1,34 +1,42 @@
> [...]
> +        "hash": "sha256:0xzynjyyr16my0wrla4ggpjbh4g7nsqixaimz5hrsqlhaa8q9hab",
> +        "lts": false
>      },
>      "6.12": {
>          "version": "6.12.1",
> -        "hash": "sha256:06f6y37fi7galj001wwrq5pz3vhdl9nryydf3f4yqwnkdpcb34q1"
> +        "hash": "sha256:06f6y37fi7galj001wwrq5pz3vhdl9nryydf3f4yqwnkdpcb34q1",
> +        "lts": false

(Or whenever kernel.org actually marks it as an LTS kernel, they haven't done that on the main page yet where the update script draws its info from.)
