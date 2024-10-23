From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puffin: init at 2.1.1
Date: Wed, 23 Oct 2024 20:17:04 +0000
Message-ID: <333574.rc1813474558@nixpkgs.nixlore.dev>
In-Reply-To: <333574.patch.9bf46703f8ac@nixpkgs.nixlore.dev>
References: <333574@nixpkgs.nixlore.dev> <333574.patch.9bf46703f8ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333574#discussion_r1813474558
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/puffin/package.nix b/pkgs/by-name/pu/puffin/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  vendorHash = "sha256-XfsGXh9nz+QJEAqtw/BfzHhSVje6q0KLsVg1ZQ6fN4U=";
> +
> +  meta = {
> +    description = "A beautiful terminal dashboard for hledger";
> +    homepage = "https://github.com/siddhantac/puffin";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ renesat ];

```suggestion
    mainProgram = "puffin";
    maintainers = with lib.maintainers; [ renesat ];
```
