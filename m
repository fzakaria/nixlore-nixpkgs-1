From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Tue, 04 Feb 2025 15:48:26 +0000
Message-ID: <372170.rc1941431866@nixpkgs.nixlore.dev>
In-Reply-To: <372170.patch.af04a80c7627@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.patch.af04a80c7627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1941431866
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostunnel/service.nix b/pkgs/by-name/gh/ghostunnel/service.nix



If we want to standardise such a file in the future, it should probably be something more like `module.nix`, such that programs that don't have a service can also define one.
