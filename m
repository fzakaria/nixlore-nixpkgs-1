From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] UNFLoader: init at 2.2
Date: Sun, 04 May 2025 18:06:53 +0000
Message-ID: <404168.rc2072675181@nixpkgs.nixlore.dev>
In-Reply-To: <404168.r2813527453@nixpkgs.nixlore.dev>
References: <404168@nixpkgs.nixlore.dev> <404168.r2813527453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404168#discussion_r2072675181
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unfloader/package.nix b/pkgs/by-name/un/unfloader/package.nix
> @@ -0,0 +1,55 @@
> +{lib, stdenv, fetchFromGitHub, ncurses, libftdi1, libusb1, pkg-config}:

You'll need to format the file using `nixfmt-rfc-style`
