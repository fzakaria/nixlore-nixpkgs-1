From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mixxc: init at 0.2.2
Date: Sun, 28 Apr 2024 11:36:13 +0000
Message-ID: <305497.rc1582089645@nixpkgs.nixlore.dev>
In-Reply-To: <305497.rc1581119827@nixpkgs.nixlore.dev>
References: <305497@nixpkgs.nixlore.dev> <305497.rc1581119827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305497#discussion_r1582089645
X-GitHub-Login: AndersonTorres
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

> Oh, I see, is there anywhere one can see or learn of all of these little details that I've missed? It would be easier if I could avoid these things to begin with to prevent having dozens of commits

https://nix.dev/guides/best-practices.html
