From: "fangpenlin" <fangpenlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beanhub-import: 1.0.7 -> 1.2.0
Date: Thu, 27 Mar 2025 23:55:27 +0000
Message-ID: <388138.rc2017734718@nixpkgs.nixlore.dev>
In-Reply-To: <388138.rc2011028436@nixpkgs.nixlore.dev>
References: <388138@nixpkgs.nixlore.dev> <388138.rc2011028436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388138#discussion_r2017734718
X-GitHub-Login: fangpenlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beanhub-import/package.nix b/pkgs/by-name/be/beanhub-import/package.nix
> @@ -1,36 +1,28 @@
> [...]
> -  pydantic,
> -  pytz,
> -  pyyaml,
> +  python3,
>  }:
>  
> -buildPythonPackage rec {
> +python3.pkgs.buildPythonPackage rec {

I see, I was thinking about getting the benefit of auto update, that's the major reason why I move it to `by-name` folder. I thought the nixpkg community is moving toward `by-name` style package, but didn't realize it doesn't cover the python library usecase. Thanks for letting me know. I will change it back shortly.
