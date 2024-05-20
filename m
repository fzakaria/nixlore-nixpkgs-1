From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.esper: init at 3.2
Date: Mon, 20 May 2024 03:04:58 +0000
Message-ID: <311759.rc1606194001@nixpkgs.nixlore.dev>
In-Reply-To: <311759.rc1601107501@nixpkgs.nixlore.dev>
References: <311759@nixpkgs.nixlore.dev> <311759.rc1601107501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311759#discussion_r1606194001
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esper/default.nix b/pkgs/development/python-modules/esper/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  fetchFromGitHub,
> +  flit-core
> +}:
> +buildPythonPackage rec {
> +  pname = "esper";
> +  version = "3.2";
> +  pyproject = true;
> +

> > since we only have python311 & python312
> 
> (39, 310, 311, 312)

I was talking with weija and he said me the *only the support for Python 3.11 and 3.12 is continuously guaranteed*. Also, it seems that `python39Packages` is not searchable on search.nixorg.org?
What sure is, that there is not support for `python38Packages`
