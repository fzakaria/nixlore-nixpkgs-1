From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/interoperability: new chapter and section on CycloneDX
Date: Sun, 02 Jun 2024 08:52:14 +0000
Message-ID: <316626.rc1623359565@nixpkgs.nixlore.dev>
In-Reply-To: <316626@nixpkgs.nixlore.dev>
References: <316626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316626#discussion_r1623359565
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/interoperability/cycloneds.md b/doc/interoperability/cycloneds.md
> @@ -0,0 +1,77 @@
> [...]
> +Narinfo properties describe component archives that may be available from binary caches.
> +The `nix:narinfo` properties should be accompanied by a `nix:store_path` property within the same property list.
> +
> +| Property                  | Description |
> +|---------------------------|-------------|
> +| `nix:narinfo:store_path`  | Store path for the given store component. |
> +| `nix:narinfo:url`         | URL path component. |
> +| `nix:narinfo:nar_hash`    | Hash of the file system object part of the component when serialized as a Nix Archive. |

I prefer to use camel-case rather than snake-case because it saves a few characters and it's common Nix style.
