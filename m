From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Documentation for the builders (renamed: build helpers)
Date: Tue, 31 Oct 2023 16:44:49 +0000
Message-ID: <262648.rc1377888776@nixpkgs.nixlore.dev>
In-Reply-To: <262648@nixpkgs.nixlore.dev>
References: <262648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262648#discussion_r1377888776
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/build-helpers.chapter.md b/doc/build-helpers/build-helpers.chapter.md
> @@ -0,0 +1,106 @@
> [...]
> +  inherit
> +    preferLocalBuild
> +    allowSubstitute
> +    ;
> +})
> +```
> +
> +and call the definition in [`all-packages.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix):

Since this is part of the rendered user docs, this should not reference Nixpkgs-internal files only relevant for contributions. Instead this should just avoid the reference to `all-packages.nix`.
