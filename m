From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenovo-legion: 0.0.12 -> 0.0.18 with patches in master
Date: Fri, 18 Oct 2024 18:10:06 +0000
Message-ID: <348417.rc1806855474@nixpkgs.nixlore.dev>
In-Reply-To: <348417.patch.f9d8517d5d23@nixpkgs.nixlore.dev>
References: <348417@nixpkgs.nixlore.dev> <348417.patch.f9d8517d5d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348417#discussion_r1806855474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
> @@ -1,37 +1,45 @@
> [...]
> -    substituteInPlace ../../extra/service/fancurve-set \
> -      --replace-fail "FOLDER=/etc/legion_linux/" "FOLDER=$out/share/legion_linux"
> +
> +    # /etc
>      substituteInPlace ./legion_linux/legion.py \
>        --replace-fail "/etc/legion_linux" "$out/share/legion_linux"
> +
> +    # /usr

I don't understand those comments
