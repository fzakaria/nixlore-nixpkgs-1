From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/interoperability: new chapter and section on CycloneDX
Date: Sun, 02 Jun 2024 08:58:38 +0000
Message-ID: <316626.rc1623360699@nixpkgs.nixlore.dev>
In-Reply-To: <316626.r2092247262@nixpkgs.nixlore.dev>
References: <316626@nixpkgs.nixlore.dev> <316626.r2092247262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316626#discussion_r1623360699
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/interoperability/cycloneds.md b/doc/interoperability/cycloneds.md
> @@ -0,0 +1,77 @@
> [...]
> +|------------------|-------------|
> +| `nix:store_path` | A Nix store path for the given component. This property should be contextualized by additional properties that describe the production of the store path, such as those from the `nix:narinfo:` and `nix:fod` namespaces. |
> +
> +
> +| Namespace     | Description |
> +|---------------|-------------|
> +| [`nix:narinfo`](#sec-interop.cylonedx-narinfo) | Namespace for properties that are specific to how a component is archived in a binary cache. |
> +| [`nix:fod`](#sec-interop.cylonedx-fod) | Namespace for properties that describe a Fixed-Output-Derivation. |

```suggestion
| [`nix:fod`](#sec-interop.cylonedx-fod) | Namespace for properties that describe a [fixed-output derivation](https://nixos.org/manual/nix/stable/glossary#gloss-fixed-output-derivation). |
```
