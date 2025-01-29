From: "jjtt" <jjtt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfv: init at 3.1.0
Date: Wed, 29 Jan 2025 18:27:47 +0000
Message-ID: <356778.rc1934382653@nixpkgs.nixlore.dev>
In-Reply-To: <356778.rc1893846062@nixpkgs.nixlore.dev>
References: <356778@nixpkgs.nixlore.dev> <356778.rc1893846062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356778#discussion_r1934382653
X-GitHub-Login: jjtt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfv/default.nix b/pkgs/development/python-modules/cfv/default.nix
> @@ -0,0 +1,24 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +}:
> +
> +buildPythonPackage rec {

Excellent suggestion. This is so much nicer now and I also figured out how to run the tests during the build. Thank you.

Could you take another look at reviewing?
