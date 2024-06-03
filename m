From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/interoperability: new chapter and section on CycloneDX
Date: Mon, 03 Jun 2024 10:53:35 +0000
Message-ID: <316626.rc1624219687@nixpkgs.nixlore.dev>
In-Reply-To: <316626.patch.0a99286c205c@nixpkgs.nixlore.dev>
References: <316626@nixpkgs.nixlore.dev> <316626.patch.0a99286c205c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316626#discussion_r1624219687
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/interoperability/cyclonedx.md b/doc/interoperability/cyclonedx.md
> @@ -0,0 +1,80 @@
> [...]
> +| `nix:fod:name`   | Derivation name, present when method is `"fetchzip"` |
> +| `nix:fod:ref`    | [Git ref](https://git-scm.com/docs/gitglossary#Documentation/gitglossary.txt-aiddefrefaref), present when method is `"fetchgit"` |
> +| `nix:fod:rev`    | [Git rev](https://git-scm.com/docs/gitglossary#Documentation/gitglossary.txt-aiddefrevisionarevision), present when method is `"fetchgit"` |
> +| `nix:fod:sha256` | FOD hash |
> +| `nix:fod:url`    | URL to fetch |
> +
> +
> +`nix:fod` properties may be extracted and evaluated to a derivation using code similar to the following:

```suggestion
`nix:fod` properties may be extracted and evaluated to a derivation using code similar to the following, assuming a fictitious function `filterPropertiesToAttrs`:
```

Just to make clear this is illustrative and won't actually work.
