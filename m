From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Sat, 23 Dec 2023 18:43:14 +0000
Message-ID: <270727.rc1435675778@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1435671728@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1435671728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1435675778
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -8,7 +8,21 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
> +  groups are created with systemd-sysusers instead of with a custom perl script.
> +
> +- A new option `system.etc.overlay.enable` was added. If enabled, `/etc` is
> +  mounted via an overlayfs instead of being created by a custom perl script.
> +
> +- It is now possible to have a completely perlless system (i.e. a system
> +  without perl). Previously, the NixOS activation depended on two perl scripts
> +  which can now replaced via an opt-in mechanism. To make your system perlless,

> Can you point them precisely?

``which can now replaced`` doesn't make grammatical sense. I'm pretty sure right? :3
