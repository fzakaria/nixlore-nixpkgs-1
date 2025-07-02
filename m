From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libxml2: split to multiple versions, init libxml2_13, add patch for 5 CVEs
Date: Wed, 02 Jul 2025 14:49:04 +0000
Message-ID: <421740.c3028167612@nixpkgs.nixlore.dev>
In-Reply-To: <421740@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740#issuecomment-3028167612
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope we can do undo it and don’t end up with five `libxml2` versions, but that doesn’t seem practical right now.

As a maintainer of `ciscoPacketTracer8`, I don't think they'll release a new version with a newer libxml2. It's mostly used in schools as an educational software with a bad release cycle, and schools tend to use outdated softwares (one of it only runs on a Windows XP VM). I'm not sure about `plex-desktop`, hopefully they'll update it soon

If it becomes a maintenance burder, we can consider separating the `libxml2_2_13` nix expression from the latest `libxml2`, or at last move `ciscoPacketTracer8` (and `ciscoPacketTracer7`) into a different repo like NUR
