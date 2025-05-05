From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: restore darwin support
Date: Mon, 05 May 2025 14:34:22 +0000
Message-ID: <403993.c2851213812@nixpkgs.nixlore.dev>
In-Reply-To: <403993@nixpkgs.nixlore.dev>
References: <403993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403993#issuecomment-2851213812
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where Darwin support was dropped in the linked PR it was noted:
> I think we should drop Darwin support, since the Zoom package for macOS is so much more reliable and I know of no Darwin users.

For what it's worth, I'm one such Darwin user. Every program I can install via Nix configuration using `nix-darwin` is a win and I definitely prefer getting zoom this way.
