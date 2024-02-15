From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwalkingpad: init at 0.1-git.556bca7
Date: Thu, 15 Feb 2024 11:47:28 +0000
Message-ID: <289023.rc1490890655@nixpkgs.nixlore.dev>
In-Reply-To: <289023.patch.061831c67a31@nixpkgs.nixlore.dev>
References: <289023@nixpkgs.nixlore.dev> <289023.patch.061831c67a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289023#discussion_r1490890655
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qwalkingpad/default.nix b/pkgs/applications/misc/qwalkingpad/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, wrapQtAppsHook
> +, fetchFromGitHub
> +, cmake
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "qwalkingpad";
> +  version = "0.1-git.556bca7";

Version `0.1` is based on their tagged Windows release. They don't tag releases for other platforms, hence the `-git.556bca7` suffix. I intend to ask them to push a tag.
