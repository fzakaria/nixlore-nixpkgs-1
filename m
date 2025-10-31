From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rolesum: init at 1.5.6
Date: Fri, 31 Oct 2025 17:14:57 +0000
Message-ID: <409710.rc2482162601@nixpkgs.nixlore.dev>
In-Reply-To: <409710.rc2481506470@nixpkgs.nixlore.dev>
References: <409710@nixpkgs.nixlore.dev> <409710.rc2481506470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409710#discussion_r2482162601
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-rolesum/package.nix b/pkgs/by-name/ku/kubectl-rolesum/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-Nj4LyAruyDyX9NR0bTQzuAaLPBZNLeVWilobGlHop/o=";
> +  };
> +
> +  vendorHash = "sha256-nt/GOG4kdUrmOsMnFs6fNwiBZDVXoa7OdwnZsD2cPy8=";
> +
> +  ldflags = [
> +    "-X github.com/Ladicle/kubectl-rolesum/cmd.version=${finalAttrs.version}"
> +  ];

I think the best and current reference for nixpkgs is here:

* `https://github.com/NixOS/nixpkgs/issues/346380`
* `https://github.com/NixOS/nixpkgs/pull/456918#discussion_r2480371032`
