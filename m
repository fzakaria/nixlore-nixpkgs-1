From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: use PATH to search for binaries instead of hard-coding store paths
Date: Sun, 29 Jun 2025 16:37:18 +0000
Message-ID: <350199.rc2173824828@nixpkgs.nixlore.dev>
In-Reply-To: <350199.patch.75950829755d@nixpkgs.nixlore.dev>
References: <350199@nixpkgs.nixlore.dev> <350199.patch.75950829755d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350199#discussion_r2173824828
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/env-paths.patch b/pkgs/tools/networking/networkmanager/env-paths.patch

I think with a patch of this size we need to look at getting this upstream. Otherwise it will be annoying to refresh it on updates.
