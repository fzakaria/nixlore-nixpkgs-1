From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] githooks: init at 3.0.1
Date: Tue, 23 Apr 2024 11:45:59 +0000
Message-ID: <306125.rc1576112166@nixpkgs.nixlore.dev>
In-Reply-To: <306125.patch.3cbfe5c47b18@nixpkgs.nixlore.dev>
References: <306125@nixpkgs.nixlore.dev> <306125.patch.3cbfe5c47b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306125#discussion_r1576112166
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/githooks/package.nix b/pkgs/by-name/gi/githooks/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  vendorHash = "sha256-ZcDD4Z/thtyCvXg6GzzKC/FSbh700QEaqXU8FaZaZc4=";
> +  nativeBuildInputs = [makeWrapper];
> +  buildInputs = [git];
> +
> +  ldflags = [
> +    "-s" # Disable symbole table.
> +    "-w" # Disable DWARF generation.
> +  ];

```suggestion
  ldflags = [
    "-s" "-w"
  ];
```
