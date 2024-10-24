From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scienceplots: init at 2.1.1
Date: Thu, 24 Oct 2024 07:13:25 +0000
Message-ID: <318346.rc1814399645@nixpkgs.nixlore.dev>
In-Reply-To: <318346@nixpkgs.nixlore.dev>
References: <318346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318346#discussion_r1814399645
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scienceplots/package.nix b/pkgs/by-name/sc/scienceplots/package.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, python3Packages
> +, fetchPypi
> +}:
> +
> +python3Packages.buildPythonPackage rec {

should be in pkgs/development/python-modules
