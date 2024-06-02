From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/interoperability: new chapter and section on CycloneDX
Date: Sun, 02 Jun 2024 09:05:04 +0000
Message-ID: <316626.rc1623361783@nixpkgs.nixlore.dev>
In-Reply-To: <316626.r2092247262@nixpkgs.nixlore.dev>
References: <316626@nixpkgs.nixlore.dev> <316626.r2092247262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316626#discussion_r1623361783
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/interoperability/cycloneds.md b/doc/interoperability/cycloneds.md
> @@ -0,0 +1,77 @@
> [...]
> +The `nix:fod:method` property is required and must be accompanied by a `nix:store_path` property within the same property list.
> +All other properties in this namespace are method-specific.
> +
> +| Property         | Description |
> +|------------------|-------------|
> +| `nix:fod:method` | Nixpkg function that produces this FOD. Required. Examples: `"fetchzip"`, `"fetchgit"` |
> +| `nix:fod:name`   | Derivation name, present when method is `"fetchzip"` |
> +| `nix:fod:ref`    | Git ref, present when method is `"fetchgit"` |

Please link to the Git man pages (not the manual!) on ref and rev, this is known to throw people off.
