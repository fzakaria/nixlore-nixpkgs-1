From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: pin uid/gid of jellyfin to 330
Date: Sat, 23 Mar 2024 14:02:18 +0000
Message-ID: <292327.r1956384865@nixpkgs.nixlore.dev>
In-Reply-To: <292327@nixpkgs.nixlore.dev>
References: <292327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292327#pullrequestreview-1956384865
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> I have used this to sync jellyfin uid/gid in multiple hosts.

> Any service sharing files over multiple hosts. Like, using NFS to share files between multiple service instances.

I don't think the standard jellyfin behavior requires this and hardcoded IDs should only be used of the application absolute requires them.

This is very specific to your setup and not standard. This change belongs into your config and not nixpkgs.
