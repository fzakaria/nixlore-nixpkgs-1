From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Tue, 04 Feb 2025 16:15:02 +0000
Message-ID: <372170.rc1941486599@nixpkgs.nixlore.dev>
In-Reply-To: <372170.rc1941431866@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.rc1941431866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1941486599
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostunnel/service.nix b/pkgs/by-name/gh/ghostunnel/service.nix

That could be an interesting generalization of this concept, modules that contribute things other than services.
We could use the more general name `module` instead of `service` for that, if and when we get to it.
Things like programs are a bit more global, contributing definitions to things like `environment.systemPackages`, which may conflict.
Services tend to be more composable, so that's a good place to start for now.
