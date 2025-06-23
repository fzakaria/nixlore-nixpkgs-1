From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerotier: add zerotier-systemd-manager AND corresponding service option
Date: Mon, 23 Jun 2025 11:25:54 +0000
Message-ID: <417102.rc2161378595@nixpkgs.nixlore.dev>
In-Reply-To: <417102.patch.18531dbee843@nixpkgs.nixlore.dev>
References: <417102@nixpkgs.nixlore.dev> <417102.patch.18531dbee843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417102#discussion_r2161378595
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zerotier-systemd-manager/package.nix b/pkgs/by-name/ze/zerotier-systemd-manager/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    description = "Get ZeroTier playing nice with systemd-networkd and resolvectl";
> +    homepage = "https://github.com/zerotier/zerotier-systemd-manager";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [
> +      x-zvf
> +    ];
> +    platforms = lib.platforms.linux;
> +  };

Set mainProgram here.
