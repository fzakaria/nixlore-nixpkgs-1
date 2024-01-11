From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update content on dockerTools.buildImage and follow doc conventions
Date: Thu, 11 Jan 2024 18:32:01 +0000
Message-ID: <278956.rc1449251230@nixpkgs.nixlore.dev>
In-Reply-To: <278956.rc1449139096@nixpkgs.nixlore.dev>
References: <278956@nixpkgs.nixlore.dev> <278956.rc1449139096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278956#discussion_r1449251230
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -36,84 +48,216 @@ buildImage {
> [...]
>  
> -```ShellSession
> -$ docker images
> -REPOSITORY   TAG      IMAGE ID       CREATED              SIZE
> -hello        latest   de2bf4786de6   About a minute ago   25.2MB
> -```
> +  If a derivation is used in this attribute, its output path will be used instead.
> +  Because of this, it's a common usage to see `pkgs.buildEnv` used in this attribute.

> I think we should always link to a page (e.g. in the Nix manual or nix.dev) that clarifies and disambiguates terms, as well as serve as a writing guide

I agree with this. I'm already working on the next section of `dockerTools` and encountered a similar issue when talking about Nix store objects and Nix store paths.

Given that the content related to contributing was moved out of the Nix manual, I think nix.dev is a more appropriate place to put this guide. I'll treat it as a separate piece of work not linked to this one to keep the scope of this PR focused.
