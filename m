From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overpush: init at 0.4.3
Date: Tue, 24 Jun 2025 20:27:41 +0000
Message-ID: <419205.rc2164844372@nixpkgs.nixlore.dev>
In-Reply-To: <419205.rc2164839836@nixpkgs.nixlore.dev>
References: <419205@nixpkgs.nixlore.dev> <419205.rc2164839836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419205#discussion_r2164844372
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overpush/package.nix b/pkgs/by-name/ov/overpush/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    "-w"
> +  ];
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  doInstallCheck = true;

Hi,

It seems so to me, but I can delete it while I put the version check in.

Best Regards
