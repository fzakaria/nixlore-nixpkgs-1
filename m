From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: add updateScript
Date: Sat, 21 Dec 2024 23:14:37 +0000
Message-ID: <367186.rc1894701113@nixpkgs.nixlore.dev>
In-Reply-To: <367186.rc1894677349@nixpkgs.nixlore.dev>
References: <367186@nixpkgs.nixlore.dev> <367186.rc1894677349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367186#discussion_r1894701113
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -10,6 +10,7 @@
>    llvmPackages,
>    musl,
>    xorg,
> +  nix-update-script,

I've tried it locally and only `src.hash` is updated. Perhaps `nixpkgs-update` bot can handle that on its own?
I updated the PR. Anyway we can check the logs and revisit this again if it doesn't work. Thanks!
