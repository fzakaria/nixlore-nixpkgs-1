From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainfrog: init at 0.2.4
Date: Tue, 24 Sep 2024 10:50:02 +0000
Message-ID: <342487.rc1773106907@nixpkgs.nixlore.dev>
In-Reply-To: <342487.rc1771271230@nixpkgs.nixlore.dev>
References: <342487@nixpkgs.nixlore.dev> <342487.rc1771271230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342487#discussion_r1773106907
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainfrog/package.nix b/pkgs/by-name/ra/rainfrog/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "rainfrog";
> +    rev = "v${version}";
> +    hash = "sha256-2eadWYQbCRd9HkTvzwMo6qeCoFB6359TUpLFY5wkl7s=";
> +  };
> +
> +  cargoHash = "sha256-PVSnooNPzaM96iX7BkYI2r9ZtK19plonzbC8RW/jcNU=";
> +
> +  passthru.updateScript = nix-update-script { };

Ah, that makes sense. I can find a couple of examples. Don't have any time the coming days though. I've added it to my todo list so I'll definitely PR it a bit later
