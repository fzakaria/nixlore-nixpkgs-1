From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Thu, 21 Dec 2023 09:56:43 +0000
Message-ID: <271342.rc1433838571@nixpkgs.nixlore.dev>
In-Reply-To: <271342.rc1430857307@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.rc1430857307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1433838571
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzen-smu/monitor-cpu.nix b/pkgs/os-specific/linux/ryzen-smu/monitor-cpu.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchFromGitLab }:

I‘m not sure. Seems that `ryzen_smu` supports my 7840U, but `monitor-cpu` doesn't. I failed to test it, and will manager to get another AMD device this weekend.
