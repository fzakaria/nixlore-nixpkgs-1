From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overpush: init at 0.4.3
Date: Tue, 24 Jun 2025 20:24:46 +0000
Message-ID: <419205.rc2164839836@nixpkgs.nixlore.dev>
In-Reply-To: <419205.patch.f1861478f944@nixpkgs.nixlore.dev>
References: <419205@nixpkgs.nixlore.dev> <419205.patch.f1861478f944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419205#discussion_r2164839836
X-GitHub-Login: GaetanLepage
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

Does this do anything?
