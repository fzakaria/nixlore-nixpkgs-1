From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/xen: declarative `libxenlight`, part I
Date: Sat, 19 Jul 2025 10:03:42 +0000
Message-ID: <363388.rc2217265000@nixpkgs.nixlore.dev>
In-Reply-To: <363388.rc2215727657@nixpkgs.nixlore.dev>
References: <363388@nixpkgs.nixlore.dev> <363388.rc2215727657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363388#discussion_r2217265000
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen/oxenstored.nix b/nixos/modules/virtualisation/xen/oxenstored.nix
> @@ -0,0 +1,142 @@
> +# Xen Project Hypervisor OCaml-based Xen Store Daemon configuration.
> +# Used in dom0 by default, but can also be used in a stubdomain.

Hey, thanks for reviewing! I'm a bit busy with other projects at the moment, and I haven't gotten around to fixing the Xen Store config yet.

You're right, this is probably very wrong as it stands, and so far I don't think anyone is running the store in a NixOS stubdom. When I have more time again, I'll look into this PR again.
