From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/systemd: remove support for legacy cgroup hierachy
Date: Wed, 31 Jul 2024 11:21:03 +0000
Message-ID: <331248.rc1698342637@nixpkgs.nixlore.dev>
In-Reply-To: <331248.rc1698340636@nixpkgs.nixlore.dev>
References: <331248@nixpkgs.nixlore.dev> <331248.rc1698340636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331248#discussion_r1698342637
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ananicy.nix b/nixos/modules/services/misc/ananicy.nix

If this doesn't work with any supported kernel configuration, the module should be removed IMHO.
