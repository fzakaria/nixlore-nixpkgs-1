From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sat-tmp: init at 0.8.0
Date: Tue, 15 Jul 2025 10:53:21 +0000
Message-ID: <425287.rc2207144601@nixpkgs.nixlore.dev>
In-Reply-To: <425287.rc2206661338@nixpkgs.nixlore.dev>
References: <425287@nixpkgs.nixlore.dev> <425287.rc2206661338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425287#discussion_r2207144601
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sat-tmp/default.nix b/pkgs/development/python-modules/sat-tmp/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  # Taken from import_test.py
> +  pythonImportsCheck = [
> +    "sat_tmp.wokkel.pubsub"
> +    "sat_tmp.wokkel.rsm"
> +    "sat_tmp.wokkel.mam"
> +  ];
> +
> +  # no pytest tests exist

Most reviewers I've interacted with prefer a comment that clearly shows that there aren't any upstream pytests.
