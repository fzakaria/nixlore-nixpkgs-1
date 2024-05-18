From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubefetch: init at 0.7.2
Date: Sat, 18 May 2024 21:26:24 +0000
Message-ID: <312735.rc1605899278@nixpkgs.nixlore.dev>
In-Reply-To: <312735.r2064951525@nixpkgs.nixlore.dev>
References: <312735@nixpkgs.nixlore.dev> <312735.r2064951525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312735#discussion_r1605899278
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kubefetch/default.nix b/pkgs/tools/misc/kubefetch/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    description = "Neofetch for Kubernetes Clusters";
> +    longDescription = ''
> +      A neofetch-like tool to show info about your Kubernetes Cluster.
> +    '';
> +    homepage = "https://github.com/jkulzer/kubefetch";
> +    platforms = platforms.all;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ wrmilling ];

```suggestion
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ wrmilling ];
```
