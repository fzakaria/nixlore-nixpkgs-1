From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Thu, 22 Aug 2024 12:24:34 +0000
Message-ID: <332612.rc1726956775@nixpkgs.nixlore.dev>
In-Reply-To: <332612.patch.f72e74d7aef1@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.patch.f72e74d7aef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1726956775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/install-shell-files/default.nix b/pkgs/test/install-shell-files/default.nix

> Further, to keep the top-level `tests` attribute, a green alias is kept in the
place of older file.

Why not just update that instead of keeping this almost empty file?
