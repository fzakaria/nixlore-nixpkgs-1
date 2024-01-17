From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: clarify guidelines for `meta.mainProgram`
Date: Wed, 17 Jan 2024 13:05:37 +0000
Message-ID: <281490.rc1455514345@nixpkgs.nixlore.dev>
In-Reply-To: <281490.rc1455362047@nixpkgs.nixlore.dev>
References: <281490@nixpkgs.nixlore.dev> <281490.rc1455362047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281490#discussion_r1455514345
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -384,7 +384,7 @@ All versions of a package _must_ be included in `all-packages.nix` to make sure
>  * `meta.license` must be set and match the upstream license.
>    * If there is no upstream license, `meta.license` should default to `lib.licenses.unfree`.
>    * If in doubt, try to contact the upstream developers for clarification.
> -* `meta.mainProgram` must be set when appropriate.
> +* `meta.mainProgram` must be set when there is any main executable for the package in `$bin/bin` or `$out/bin`. Always use a hardcoded string (don't use `pname`, for example).

@Atemu I really like "considered the primary way of interacting with the package" maybe we can use this wording in documentation 

I also like your last paragraph . Maybe case by case treatment is easier 

> easy way to do this would be to simply ask in the PR adding the package and/or meta.mainProgram. If the opinion is split and it's not just someone having a super niche use-case, there should probably be no meta.mainProgram.
