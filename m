From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.skops: conditionally disable unit test that segfaults on Darwin
Date: Sun, 08 Sep 2024 21:11:30 +0000
Message-ID: <340596.rc1749359830@nixpkgs.nixlore.dev>
In-Reply-To: <340596.rc1749356691@nixpkgs.nixlore.dev>
References: <340596@nixpkgs.nixlore.dev> <340596.rc1749356691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340596#discussion_r1749359830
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

Apparently it won't parse withut the explicit import. (ofBorg just failed it for that reason).
