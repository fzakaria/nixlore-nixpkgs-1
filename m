From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Sun, 22 Sep 2024 14:57:17 +0000
Message-ID: <341598.rc1770573124@nixpkgs.nixlore.dev>
In-Reply-To: <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev> <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#discussion_r1770573124
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crab-hole.nix b/nixos/modules/services/networking/crab-hole.nix
> @@ -0,0 +1,334 @@
> [...]
> +    };
> +  };
> +
> +  meta.maintainers = [
> +    lib.maintainers.NiklasVousten
> +  ];
> +  # Readme from upstream
> +  meta.doc = pkgs.writeText "crab-hole.md" ''

Please move the doc to its own file
```suggestion
  meta.doc = ./crab-hole.md;
```
