From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mixxc: init at 0.2.2
Date: Fri, 26 Apr 2024 14:10:39 +0000
Message-ID: <305497.rc1581094774@nixpkgs.nixlore.dev>
In-Reply-To: <305497.rc1580950929@nixpkgs.nixlore.dev>
References: <305497@nixpkgs.nixlore.dev> <305497.rc1580950929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305497#discussion_r1581094774
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mixxc/package.nix b/pkgs/by-name/mi/mixxc/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  libpulseaudio,
> +  gtk4-layer-shell,
> +  gtk4,
> +  libxcb,
> +  installShellFiles,
> +  enableWayland ? false,
> +  enableSass ? false,
> +  enableX11 ? false,

I realize that is a good idea now that you mention it
