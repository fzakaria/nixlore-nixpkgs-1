From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsupermesh: init at 2025.3.0
Date: Wed, 30 Apr 2025 19:32:08 +0000
Message-ID: <403098.rc2069322913@nixpkgs.nixlore.dev>
In-Reply-To: <403098.rc2069239364@nixpkgs.nixlore.dev>
References: <403098@nixpkgs.nixlore.dev> <403098.rc2069239364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403098#discussion_r2069322913
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libsupermesh/default.nix b/pkgs/development/python-modules/libsupermesh/default.nix
> @@ -0,0 +1,58 @@
> +{

the pythonPackages.libsupermesh use the backend scikit-build-core, and the cmake variable SKBUILD is defined by 2,
thus the configure settings can be vary different (e.g. SKBUILD  does not build test).

pythonPackages.libsupermesh install lib under lib/python3.12/site-packages/libsupermesh/lib which is different the outputs of libsupermesh, pythonPackages.libsupermesh also has some addtional dist information for python module libsupermesh.
