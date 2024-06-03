From: "traverseda" <traverseda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.py-slvs: init at 1.0.6
Date: Mon, 03 Jun 2024 16:42:58 +0000
Message-ID: <316751.rc1624763508@nixpkgs.nixlore.dev>
In-Reply-To: <316751.rc1624422966@nixpkgs.nixlore.dev>
References: <316751@nixpkgs.nixlore.dev> <316751.rc1624422966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316751#discussion_r1624763508
X-GitHub-Login: traverseda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-slvs/default.nix b/pkgs/development/python-modules/py-slvs/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildPythonPackage,
> +  fetchPypi,
> +  swig,
> +  cmake,
> +  ninja,
> +  setuptools,
> +  scikit-build,
> +  maintainers,

Yeah, I think I've got that figured out. I'll be going through your feedback in more detail once I got off work. I didn't see your feedback before the most recent changes I pushed, and it won't let me merge them in automatically, but I'll be going over it all this evening.

I noticed that in your feedback here: https://github.com/NixOS/nixpkgs/pull/316751#discussion_r1623913635 and I'll be applying that
