From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.skops: conditionally disable unit test that segfaults on Darwin
Date: Sun, 08 Sep 2024 21:02:52 +0000
Message-ID: <340596.rc1749357928@nixpkgs.nixlore.dev>
In-Reply-To: <340596.rc1749356691@nixpkgs.nixlore.dev>
References: <340596@nixpkgs.nixlore.dev> <340596.rc1749356691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340596#discussion_r1749357928
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skops/default.nix b/pkgs/development/python-modules/skops/default.nix
> @@ -10,6 +10,7 @@
>    matplotlib,
>    pandas,
>    scikit-learn,
> +  stdenvNoCC,

Done. I learn something new with each PR :)
