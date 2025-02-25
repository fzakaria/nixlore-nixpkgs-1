From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Tue, 25 Feb 2025 15:24:07 +0000
Message-ID: <384974.rc1970007978@nixpkgs.nixlore.dev>
In-Reply-To: <384974.patch.01b810021c75@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev> <384974.patch.01b810021c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#discussion_r1970007978
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radarr/package.nix b/pkgs/by-name/ra/radarr/package.nix
> @@ -0,0 +1,205 @@
> [...]
> +    homepage = "https://radarr.tv";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [
> +      fadenb
> +      purcell
> +      tie
> +      niklaskorz
> +    ];

```suggestion
    description = "Usenet/BitTorrent movie downloader";
    homepage = "https://radarr.video";
    changelog = "https://github.com/Radarr/Radarr/releases/tag/v${version}";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ edwtjo purcell ];
```
