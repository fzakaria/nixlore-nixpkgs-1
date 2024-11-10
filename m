From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cross-seed: init at 6.8.4
Date: Sun, 10 Nov 2024 20:28:14 +0000
Message-ID: <329243.rc1835775580@nixpkgs.nixlore.dev>
In-Reply-To: <329243.patch.299747728093@nixpkgs.nixlore.dev>
References: <329243@nixpkgs.nixlore.dev> <329243.patch.299747728093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329243#discussion_r1835775580
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cross-seed/package.nix b/pkgs/by-name/cr/cross-seed/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-2q3Q5QFpZP4yyX5+LlVOQXwbKdli4i/Lf+cITOZQkmE=";
> +  };
> +
> +  npmDepsHash = "sha256-xu3V8csBO39ZYEQ/YibrUHryPuHtVxyXR5AEAVGphGo=";
> +
> +  meta = {
> +    description = "Fully-automatic cross-seeding with Torznab";

```suggestion
    description = "Fully-automatic torrent cross-seeding with Torznab";
```
Just to give a little more context. LGTM otherwise
