From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: update dockerTools.exportImage content and use doc conventions
Date: Wed, 31 Jan 2024 20:52:25 +0000
Message-ID: <283392.rc1473452580@nixpkgs.nixlore.dev>
In-Reply-To: <283392.patch.d4477ac2f171@nixpkgs.nixlore.dev>
References: <283392@nixpkgs.nixlore.dev> <283392.patch.d4477ac2f171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283392#discussion_r1473452580
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -767,25 +767,212 @@ $ nix-prefetch-docker --image-name mysql --image-tag 5 --final-image-name eu.gcr
> [...]
> +  This must be used with `fromImageName`. Using only `fromImageTag` without `fromImageName` will make `exportImage` use the first image available in the repository
> +  :::
> +
> +  _Default value:_ `null`.
> +
> +`diskSize` (Number; _optional_)
> +
> +: Controls the disk size (in megabytes) of the VM used to merge the layers of `fromImage`.

```suggestion
: Controls the disk size (in megabytes) of the VM used to unpack the image.
```

Or is "merge" the right term? If so why?
