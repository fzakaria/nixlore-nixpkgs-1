From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added an error message when using enableFakechroot under darwin
Date: Mon, 15 Jul 2024 11:46:10 +0000
Message-ID: <327336.rc1677696425@nixpkgs.nixlore.dev>
In-Reply-To: <327336@nixpkgs.nixlore.dev>
References: <327336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327336#discussion_r1677696425
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -561,6 +561,8 @@ This allows the function to produce reproducible images.
>    This allows scripts that perform installation in `/` to work as expected.
>    This can be seen as an equivalent of `RUN ...` in a `Dockerfile`.
>  
> +This does not work under `darwin`!

I am not sure about this, as I don't see a similar mention elsewhere in the documentation - not sure if that's simply because there's a convention of not mentioning incompatibilities due to bugs or implementation deficiencies, or simply because the situation doesn't occur that much. Regardless, I think this needs to be aligned with the paragraph above.
