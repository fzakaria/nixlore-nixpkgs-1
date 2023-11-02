From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joycond-cemuhook: init at unstable-2023-08-09
Date: Thu, 02 Nov 2023 00:37:38 +0000
Message-ID: <264419.rc1379460820@nixpkgs.nixlore.dev>
In-Reply-To: <264419.rc1376701225@nixpkgs.nixlore.dev>
References: <264419@nixpkgs.nixlore.dev> <264419.rc1376701225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264419#discussion_r1379460820
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/joycond-cemuhook/default.nix b/pkgs/os-specific/linux/joycond-cemuhook/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, python3Packages, fetchFromGitHub}:
> +
> +python3Packages.buildPythonPackage {
> +  pname = "joycond-cemuhook";
> +  format = "pyproject";
> +  version = "unstable-2023-9-3";

My bad I have no clue how I got that date wrong. I guess I just read it wrong.
