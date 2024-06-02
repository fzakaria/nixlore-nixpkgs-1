From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/interoperability: new chapter and section on CycloneDX
Date: Sun, 02 Jun 2024 09:03:37 +0000
Message-ID: <316626.rc1623361565@nixpkgs.nixlore.dev>
In-Reply-To: <316626.r2092247262@nixpkgs.nixlore.dev>
References: <316626@nixpkgs.nixlore.dev> <316626.r2092247262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316626#discussion_r1623361565
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/interoperability/cycloneds.md b/doc/interoperability/cycloneds.md
> @@ -0,0 +1,77 @@
> [...]
> +| `nix:narinfo:system`      | The hardware and software platform on which this component is produced. |
> +| `nix:narinfo:sig`         | Signatures claiming that this component is what it claims to be. |
> +| `nix:narinfo:ca`          | Content address of this store object's file system object, used to compute its store path. |
> +| `nix:narinfo:references`  | A whitespace separated array of store paths that this component references. |
> +
> +### `nix:fod` {#sec-interop.cylonedx-fod}
> +
> +FOD properties describe a Fixed-Output-Derivation as a method and attributes passed to a function that implements the given method.

```suggestion
FOD properties describe a fixed-output derivation as a method, and attributes passed to a function that implements the given method.
```

This is a bit hard to parse, but I think I understand what it means after reading the table. Maybe add a link to the FOD glossary entry here too.
