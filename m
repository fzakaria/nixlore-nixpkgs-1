From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: extend USAGE.md with package override instructions
Date: Sun, 15 Jun 2025 10:31:07 +0000
Message-ID: <416812.rc2147520309@nixpkgs.nixlore.dev>
In-Reply-To: <416812.rc2147517609@nixpkgs.nixlore.dev>
References: <416812@nixpkgs.nixlore.dev> <416812.rc2147517609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416812#discussion_r2147520309
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/docs/USAGE.md b/pkgs/applications/networking/cluster/k3s/docs/USAGE.md
> @@ -64,3 +64,37 @@ Tip: If you run into connectivity issues between nodes for specific applications
> [...]
> +    src = k3sRepo;
> +    inherit vendorHash;
> +  };
> +}).overrideAttrs
> +  (_: {
> +    src = k3sRepo;
> +    inherit vendorHash;
> +  })

Lol didn't know this was valid :eyes: thx :laughing:
