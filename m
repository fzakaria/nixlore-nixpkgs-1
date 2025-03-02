From: "GameDungeon" <GameDungeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recon-ng: init at 5.1.2
Date: Sun, 02 Mar 2025 18:05:06 +0000
Message-ID: <365416.rc1976683488@nixpkgs.nixlore.dev>
In-Reply-To: <365416.rc1976647718@nixpkgs.nixlore.dev>
References: <365416@nixpkgs.nixlore.dev> <365416.rc1976647718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365416#discussion_r1976683488
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recon-ng/package.nix b/pkgs/by-name/re/recon-ng/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  python3,
> +  substituteAll,
> +  fetchpatch,
> +}:
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "recon-ng";
> +  version = "5.1.2";
> +

Adding this actually breaks the build of an otherwise working app. Not sure what to do about that.
