From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Mon, 26 Aug 2024 19:09:10 +0000
Message-ID: <324911.rc1731690307@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1731497724@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1731497724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1731690307
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md

Eh, we're not obligated to ship every piece of supported software in the universe. It can be the minimum supported version in Nixpkgs, like the ZFS "latest supported" kernels. Since ~nobody will be using this yet and it's not in stable it'd be okay to drop without deprecation.
