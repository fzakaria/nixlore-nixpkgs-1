From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: 2.14.2 -> 2.15.0
Date: Tue, 08 Oct 2024 11:11:23 +0000
Message-ID: <347261.rc1791677456@nixpkgs.nixlore.dev>
In-Reply-To: <347261.rc1791547377@nixpkgs.nixlore.dev>
References: <347261@nixpkgs.nixlore.dev> <347261.rc1791547377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347261#discussion_r1791677456
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
> @@ -2,35 +2,35 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> -  pnpm_8,
> +  pnpm_9,

hello, can you clarify your suggestion?
the `astro-language-server` is not imported in `all-packages.nix` since it uses `by-name`

update:
nevermind, I think I understand now
