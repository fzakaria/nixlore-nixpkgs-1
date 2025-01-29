From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfv: init at 3.1.0
Date: Wed, 29 Jan 2025 18:55:35 +0000
Message-ID: <356778.rc1934419596@nixpkgs.nixlore.dev>
In-Reply-To: <356778.rc1893846062@nixpkgs.nixlore.dev>
References: <356778@nixpkgs.nixlore.dev> <356778.rc1893846062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356778#discussion_r1934419596
X-GitHub-Login: FliegendeWurst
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

Had another look :)

I can review functionality most likely tomorrow.
