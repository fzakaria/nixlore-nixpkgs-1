From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Tue, 09 Jan 2024 01:05:08 +0000
Message-ID: <271342.rc1445524312@nixpkgs.nixlore.dev>
In-Reply-To: <271342.rc1442525497@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.rc1442525497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1445524312
X-GitHub-Login: PhDyellow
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

Then the version would be from the original repo, but it would still be unstable.
