From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added an error message when using enableFakechroot under darwin
Date: Mon, 15 Jul 2024 15:30:19 +0000
Message-ID: <327336.rc1678019407@nixpkgs.nixlore.dev>
In-Reply-To: <327336.rc1677696425@nixpkgs.nixlore.dev>
References: <327336@nixpkgs.nixlore.dev> <327336.rc1677696425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327336#discussion_r1678019407
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -561,6 +561,8 @@ This allows the function to produce reproducible images.
>    This allows scripts that perform installation in `/` to work as expected.
>    This can be seen as an equivalent of `RUN ...` in a `Dockerfile`.
>  
> +This does not work under `darwin`!

Thanks for the ping. I'm not excited about leaving documentation that may get out of date. Sure, reading that in the manual before running into the problem would be great, but I'd err towards maintainability here. If the error is self-explanatory, it should be good enough. I strongly recommend explaining in the error message *why* it doesn't work on Darwin and what to do about it (e.g. workarounds or upvoting an issue so we can keep track of interest).
