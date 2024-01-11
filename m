From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update content on dockerTools.buildImage and follow doc conventions
Date: Thu, 11 Jan 2024 15:48:54 +0000
Message-ID: <278956.rc1449057929@nixpkgs.nixlore.dev>
In-Reply-To: <278956.patch.2c9e2b6569d9@nixpkgs.nixlore.dev>
References: <278956@nixpkgs.nixlore.dev> <278956.patch.2c9e2b6569d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278956#discussion_r1449057929
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -1,33 +1,45 @@
> [...]
> +
> +The resulting repository tarball will only list a single image as specified by the `name` and `tag` attributes.
> +By default, that image will use a static creation date (see documentation for the `created` attribute).
> +This allows `buildImage` to produce reproducible images.
>  
>  []{#ex-dockerTools-buildImage}
> -[]{#ex-dockerTools-buildImage-runAsRoot}
> +:::{.example #ex-dockerTools-buildImage-runAsRoot}

We talked about whether to have examples before or after the reference and agreed that after the reference would be better. Especially with your follow-up PRs that have even more examples.
