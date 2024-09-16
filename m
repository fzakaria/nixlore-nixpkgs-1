From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop explicitly added pythonRelaxDepsHook
Date: Mon, 16 Sep 2024 05:16:29 +0000
Message-ID: <341842.rc1760542913@nixpkgs.nixlore.dev>
In-Reply-To: <341842.patch.ae4c5b2eced6@nixpkgs.nixlore.dev>
References: <341842@nixpkgs.nixlore.dev> <341842.patch.ae4c5b2eced6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341842#discussion_r1760542913
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
> @@ -53,7 +51,6 @@ buildPythonPackage rec {
>      substituteInPlace pyproject.toml \
>        --replace-fail "numpy >=2.0.0rc1" "numpy"
>    '';
> -  pythonRelaxDeps = [ "mpi4py" ];

Is this intentional? Commit messages don't mention it.
