From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Wed, 02 Dec 2026 17:10:06 +0000
Message-ID: <394610.rc4773261726@nixpkgs.nixlore.dev>
In-Reply-To: <394610.patch.331d1c94cf52@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev> <394610.patch.331d1c94cf52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#discussion_r4773261726
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoPatchPkgConfigHook/hook.sh b/pkgs/by-name/au/autoPatchPkgConfigHook/hook.sh

will try to find time to review properly later, but commenting now to express directional support for auto-propagation instead of patching this out of pkgconf. we absolutely do not want to be producing pkg-config files that the implementation that is widely deployed in other distros cannot read (even if users will generally use our pkgconf) and upstream does not seem like they will budge on this. 

(i believe ross is looking for general directional consensus and then will fix up all the docs and comments and all.)
