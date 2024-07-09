From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nn: init at 2.0.8-unstable-2024-04-08
Date: Tue, 09 Jul 2024 04:28:59 +0000
Message-ID: <325507.rc1669675515@nixpkgs.nixlore.dev>
In-Reply-To: <325507.rc1669672816@nixpkgs.nixlore.dev>
References: <325507@nixpkgs.nixlore.dev> <325507.rc1669672816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325507#discussion_r1669675515
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nn/nn/package.nix b/pkgs/by-name/nn/nn/package.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, fetchFromGitHub }:
> +stdenv.mkDerivation rec {
> +  name = "nn";
> +  version = "1.85.0";

Though for this one, I would recommend using the latest commit all the time, if there is not any issues. We can use `unstableGitUpdater` - https://github.com/NixOS/nixpkgs/blob/03c07e5a7a08a24d24bd0d0d79d0b98d3e657c18/pkgs/common-updater/unstable-updater.nix to easily update it ourselves or bots bump this
