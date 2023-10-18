From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrentstream: init at 1.0.1.6
Date: Wed, 18 Oct 2023 01:04:05 +0000
Message-ID: <261745.rc1362971937@nixpkgs.nixlore.dev>
In-Reply-To: <261745.patch.083bc4ce3f57@nixpkgs.nixlore.dev>
References: <261745@nixpkgs.nixlore.dev> <261745.patch.083bc4ce3f57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261745#discussion_r1362971937
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/torrentstream/package.nix b/pkgs/by-name/to/torrentstream/package.nix
> @@ -0,0 +1,39 @@
> +{ buildDotnetModule
> +, lib
> +, fetchFromGitHub
> +, dotnetCorePackages
> +}:

Make sure to order these correctly (last point): https://nixos.org/manual/nixpkgs/stable/#sec-syntax
