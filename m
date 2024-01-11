From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update content on dockerTools.buildImage and follow doc conventions
Date: Thu, 11 Jan 2024 16:57:08 +0000
Message-ID: <278956.rc1449145961@nixpkgs.nixlore.dev>
In-Reply-To: <278956.patch.2c9e2b6569d9@nixpkgs.nixlore.dev>
References: <278956@nixpkgs.nixlore.dev> <278956.patch.2c9e2b6569d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278956#discussion_r1449145961
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -36,84 +48,216 @@ buildImage {
> [...]
> -  config.Cmd = [ "/bin/hello" ];
> -}
> -```
> +`copyToRoot` _optional_
>  
> -Now the Docker CLI will display a reasonable date and sort the images as expected:
> +: Files to add to the generated image.
> +  This can be either a path or a list of paths.

A sentence like this appears to make an exhaustive statement, but then you back out of that later. It's best to list everything in one go.
