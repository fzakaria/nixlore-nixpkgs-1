From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/interoperability: new chapter and section on CycloneDX
Date: Sun, 02 Jun 2024 08:50:36 +0000
Message-ID: <316626.rc1623359357@nixpkgs.nixlore.dev>
In-Reply-To: <316626.r2092247262@nixpkgs.nixlore.dev>
References: <316626@nixpkgs.nixlore.dev> <316626.r2092247262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316626#discussion_r1623359357
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/interoperability/cycloneds.md b/doc/interoperability/cycloneds.md
> @@ -0,0 +1,77 @@
> [...]
> +
> +[OWASP](https://owasp.org/) [CycloneDX](https://cyclonedx.org/) is a Software [Bill of Materials](https://en.wikipedia.org/wiki/Bill_of_materials) (SBOM) standard.
> +The standards described here are for including Nix specific information within SBOMs in a way that is interoperable with external SBOM tooling.
> +
> +## `nix` Namespace Property Taxonomy  {#sec-interop.cylonedx-nix}
> +
> +The following tables describe namespaces for [properties](https://cyclonedx.org/docs/1.6/json/#components_items_properties) that may be attached to components within SBOMs.
> +Component properties are lists of name/value pairs where values must be of a string type.

```suggestion
Component properties are lists of name-value-pairs where values must be strings.
```
