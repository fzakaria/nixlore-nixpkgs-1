From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.rlax: fix build
Date: Tue, 19 Dec 2023 23:08:21 +0000
Message-ID: <275438.rc1432022822@nixpkgs.nixlore.dev>
In-Reply-To: <275438.patch.30535095d529@nixpkgs.nixlore.dev>
References: <275438@nixpkgs.nixlore.dev> <275438.patch.30535095d529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275438#discussion_r1432022822
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotnine/default.nix b/pkgs/development/python-modules/plotnine/default.nix
> @@ -1,7 +1,8 @@
>  { lib
> -, adjusttext
>  , buildPythonPackage
>  , fetchPypi

do we still need `fetchPypi`?
