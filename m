From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mixxc: init at 0.2.2
Date: Fri, 26 Apr 2024 14:32:21 +0000
Message-ID: <305497.rc1581124001@nixpkgs.nixlore.dev>
In-Reply-To: <305497.rc1581119827@nixpkgs.nixlore.dev>
References: <305497@nixpkgs.nixlore.dev> <305497.rc1581119827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305497#discussion_r1581124001
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mixxc/package.nix b/pkgs/by-name/mi/mixxc/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  wrapGAppsHook4,
> +  libxcb,
> +  installShellFiles,
> +  enableWayland ? true,
> +  enableSass ? true,
> +  enableX11 ? true,
> +}:
> +with lib;

`with lib` should not be used there? I did not know that, sorry
