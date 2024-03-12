From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kminion: init at 2.2.6
Date: Tue, 12 Mar 2024 06:35:51 +0000
Message-ID: <293189.rc1520923957@nixpkgs.nixlore.dev>
In-Reply-To: <293189.rc1516823634@nixpkgs.nixlore.dev>
References: <293189@nixpkgs.nixlore.dev> <293189.rc1516823634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293189#discussion_r1520923957
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kminion/package.nix b/pkgs/by-name/km/kminion/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-6yfQVoY/bHMA4s0IN5ltnQdHWnE3kIKza36uEcGa11U=";
> +
> +  doCheck = false;
> +
> +  passthru.updateScript = ./update.sh;
> +

Sounds correct to me, there are no other sources of truth for it for repology.
