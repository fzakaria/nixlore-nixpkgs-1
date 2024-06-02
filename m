From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mqtt2influxdb: add missing package option
Date: Sun, 02 Jun 2024 21:51:16 +0000
Message-ID: <286099.r2092611415@nixpkgs.nixlore.dev>
In-Reply-To: <286099@nixpkgs.nixlore.dev>
References: <286099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286099#pullrequestreview-2092611415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you use lib.getExe here https://github.com/Cynerd/nixpkgs/blob/mqtt2influxdb-package-fix/nixos/modules/services/misc/mqtt2influxdb.nix#L249
