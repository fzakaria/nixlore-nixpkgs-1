From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amp: 0.7.0 -> 0.7.1
Date: Wed, 30 Apr 2025 07:23:35 +0000
Message-ID: <394165.rc2068043963@nixpkgs.nixlore.dev>
In-Reply-To: <394165.patch.c83f2d45a35b@nixpkgs.nixlore.dev>
References: <394165@nixpkgs.nixlore.dev> <394165.patch.c83f2d45a35b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394165#discussion_r2068043963
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amp/package.nix b/pkgs/by-name/am/amp/package.nix
> @@ -9,46 +8,36 @@
>    xorg,
>    cmake,
>    libgit2,
> -  darwin,
>    curl,
>    writableTmpDirAsHomeHook,
> +  git,

Use `gitMinimal`.
