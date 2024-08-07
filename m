From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers: add phanirithvij, init distrobox-tui, gh-i, gitcs, go-mtree, gup
Date: Wed, 07 Aug 2024 11:42:28 +0000
Message-ID: <332765.rc1706857309@nixpkgs.nixlore.dev>
In-Reply-To: <332765.patch.77743bb232ee@nixpkgs.nixlore.dev>
References: <332765@nixpkgs.nixlore.dev> <332765.patch.77743bb232ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332765#discussion_r1706857309
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/distrobox-tui/package.nix b/pkgs/by-name/di/distrobox-tui/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-J5stvhUNaU9YMczE56vC5bw2g67zsdVWiCi8k6KV/pU=";
> +  };
> +
> +  vendorHash = "sha256-F7X3FBM/F0uPxbM3en0sk9a58O/meKnVsASgIlL7FCo=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

`-w` flag isn't needed anymore, it's included in `-s`
