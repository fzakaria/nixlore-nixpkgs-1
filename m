From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oterm: fix runtime error
Date: Fri, 10 Jan 2025 14:32:25 +0000
Message-ID: <371271.rc1910456881@nixpkgs.nixlore.dev>
In-Reply-To: <371271.rc1909905928@nixpkgs.nixlore.dev>
References: <371271@nixpkgs.nixlore.dev> <371271.rc1909905928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371271#discussion_r1910456881
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textualeffects/default.nix b/pkgs/development/python-modules/textualeffects/default.nix
> @@ -0,0 +1,42 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  pythonOlder,
> +  python3Packages,

It's needed for `hatchling`
