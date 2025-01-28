From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ficsit-cli: init at 0.6.0, maintainers: add weirdrock
Date: Tue, 28 Jan 2025 18:15:13 +0000
Message-ID: <368980.rc1932652542@nixpkgs.nixlore.dev>
In-Reply-To: <368980.rc1899992185@nixpkgs.nixlore.dev>
References: <368980@nixpkgs.nixlore.dev> <368980.rc1899992185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368980#discussion_r1932652542
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/ficsit-cli/package.nix b/pkgs/by-name/fi/ficsit-cli/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  stdenv,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +buildGoModule rec {
> +  pname = "ficsit-cli";
> +  version = "0.6.0";
> +  commit = "5dc8bdbaf6e8d9b1bcd2895e389d9d072d454e15";

You are right to include the commit hash then. Though it is a bit redundant when building from a tagged release.
