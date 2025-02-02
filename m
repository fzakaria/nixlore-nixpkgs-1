From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Sun, 02 Feb 2025 16:20:23 +0000
Message-ID: <341963.rc1938527737@nixpkgs.nixlore.dev>
In-Reply-To: <341963.rc1938527019@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev> <341963.rc1938527019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#discussion_r1938527737
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  nixosTests,
> +  nodejs,
> +  npmHooks,
> +  pkgs,
> +  playwright-driver,
> +  python3Packages,
> +  stdenvNoCC,
> +  uwsgi,

I prefer to sort them alphabetically, to make it easier to find whether a specific entry is in the list, rather than by order of appearance, because I don't know how the latter helps anyone read the code. But I'll move `lib` and `stdenvNoCC`, and I'd be willing to listen to arguments for why order of appearance is useful :smile:.
