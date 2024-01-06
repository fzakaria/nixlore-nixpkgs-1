From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Sat, 06 Jan 2024 03:20:45 +0000
Message-ID: <271342.rc1443600624@nixpkgs.nixlore.dev>
In-Reply-To: <271342.rc1442525497@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.rc1442525497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1443600624
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzen-monitor-ng/default.nix b/pkgs/os-specific/linux/ryzen-monitor-ng/default.nix
> @@ -0,0 +1,45 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ryzen_monitor_ng";
> +  version = "2.0.5";

plasmin’s repo doesn't have any tag, it makes it difficult to find out the latest version. I don't know if it should have a version from a more original repo, but don't oppose it.
