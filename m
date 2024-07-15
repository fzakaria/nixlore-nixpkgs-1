From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] birdtray: fix PATH handling, move to by-name
Date: Mon, 15 Jul 2024 14:41:02 +0000
Message-ID: <327363.rc1677944735@nixpkgs.nixlore.dev>
In-Reply-To: <327363.rc1677940700@nixpkgs.nixlore.dev>
References: <327363@nixpkgs.nixlore.dev> <327363.rc1677940700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327363#discussion_r1677944735
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/birdtray/package.nix b/pkgs/by-name/bi/birdtray/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      name = "fix-path-handling.patch";
> +      url = "https://github.com/gyunaev/birdtray/commit/54b304d92188429792c264b07ff45897699f2d3e.patch";
> +      hash = "sha256-ME635Kt1b9RJKCqtAZBFa93OIA0u2Z4tWIlGcI374j0=";
> +    })
> +  ];
> +
> +  qtWrapperArgs = [
> +    "--prefix PATH : ${lib.makeBinPath [ thunderbird ]}"

Fair enough, I went back and forth on this, I can see arguments for both. Anyway, updated.
