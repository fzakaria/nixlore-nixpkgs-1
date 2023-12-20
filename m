From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Wed, 20 Dec 2023 12:10:24 +0000
Message-ID: <271342.rc1432637578@nixpkgs.nixlore.dev>
In-Reply-To: <271342.rc1430857307@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.rc1430857307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1432637578
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzen-smu/monitor-cpu.nix b/pkgs/os-specific/linux/ryzen-smu/monitor-cpu.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchFromGitLab }:

Good point. May I modify this PR and model it after your patches? I wasn't sure having `monitor-cpu` was even a good idea at all, it gives incorrect readings on my system.
