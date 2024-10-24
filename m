From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stract: init at version 0-unstable-2024-09-14
Date: Thu, 24 Oct 2024 17:54:16 +0000
Message-ID: <343811.rc1815493476@nixpkgs.nixlore.dev>
In-Reply-To: <343811.patch.8a359b2b27f0@nixpkgs.nixlore.dev>
References: <343811@nixpkgs.nixlore.dev> <343811.patch.8a359b2b27f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343811#discussion_r1815493476
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stract/package.nix b/pkgs/by-name/st/stract/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "stract";
> +    rev = "21d28ea86d9ff19ccb4c25b1bdde67e5ec302d79";
> +    hash = "sha256-7Uvo5+saxwTMQjfDliyOYC6j6LbpMf/FiONfX38xepI=";
> +  };
> +
> +  cargoHash = "sha256-7Skbeeev/xBAhlcyOsYpDJB9LnZpT66D0Fu1I/jIBso=";
> +
> +  cargoDepsName = pname;

```suggestion
  cargoDepsName = stract;
```
Don't interpolate `pname`.
