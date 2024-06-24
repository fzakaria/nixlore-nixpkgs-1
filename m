From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: build from source
Date: Mon, 24 Jun 2024 17:19:33 +0000
Message-ID: <291640.rc1651373536@nixpkgs.nixlore.dev>
In-Reply-To: <291640.patch.b7c782f8a414@nixpkgs.nixlore.dev>
References: <291640@nixpkgs.nixlore.dev> <291640.patch.b7c782f8a414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291640#discussion_r1651373536
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +      ./update.py;
> +  };
> +
> +  meta = {
> +    description = "Smart PVR for newsgroup and bittorrent users";
> +    homepage = "https://sonarr.tv";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ fadenb purcell tie ];

Thank goodness you're adding yourself as a maintainer for this, because maintaining this new version of the derivation is likely beyond my wizard level.
