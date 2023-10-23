From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mystmd: init at 1.1.22
Date: Mon, 23 Oct 2023 03:29:54 +0000
Message-ID: <262829.rc1368088773@nixpkgs.nixlore.dev>
In-Reply-To: <262829.rc1368077463@nixpkgs.nixlore.dev>
References: <262829@nixpkgs.nixlore.dev> <262829.rc1368077463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262829#discussion_r1368088773
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mystmd/package.nix b/pkgs/by-name/my/mystmd/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-jx/UCC/Cl5kqAbMzeikTmrx9xWS02OCp3rn0pvtIAPY=";
> +  };
> +
> +  npmDepsHash = "sha256-1qQ19iB7N+KvO1uUdEMU1iN91FMQs4wzfTCdv6wfn30=";
> +
> +  dontNpmInstall = true;
> +
> +  installPhase = ''

Fixed. Thanks!
