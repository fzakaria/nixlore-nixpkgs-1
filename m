From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Documentation for the builders (renamed: build helpers)
Date: Tue, 31 Oct 2023 18:14:07 +0000
Message-ID: <262648.rc1378001159@nixpkgs.nixlore.dev>
In-Reply-To: <262648.rc1377888776@nixpkgs.nixlore.dev>
References: <262648@nixpkgs.nixlore.dev> <262648.rc1377888776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262648#discussion_r1378001159
X-GitHub-Login: ShamrockLee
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

Addressed.
