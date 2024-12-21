From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managarr: init at v0.4.2
Date: Sat, 21 Dec 2024 13:05:34 +0000
Message-ID: <367042.rc1894625743@nixpkgs.nixlore.dev>
In-Reply-To: <367042.rc1894596949@nixpkgs.nixlore.dev>
References: <367042@nixpkgs.nixlore.dev> <367042.rc1894596949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367042#discussion_r1894625743
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/managarr/package.nix b/pkgs/by-name/ma/managarr/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-sZDkvIVFCilXNRhoeGudoPE+/62yIMElFoOx+XESWOA=";
> +  };
> +
> +  cargoHash = "sha256-owXHTMf7aI/QHUCls0udzpPXTCqB5urMPvrMBtQFCXM=";
> +
> +  nativeBuildInputs = [ perl ];
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

> Regarding the commit history, is it fine to keep it like this or should commits be squashed?

The commits should be squashed, but if someone is unable to do so we can squash merge from GitHub to squash into a single commit. 

> For the current version, I'll leave it as is and include nix-update when the next package update hits

You do you 🤷🏻‍♂️
