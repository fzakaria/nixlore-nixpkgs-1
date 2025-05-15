From: "Emman-pip" <Emman-pip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ciscoPacketTracer8: fix script modules
Date: Thu, 15 May 2025 09:31:46 +0000
Message-ID: <356289.c2883175150@nixpkgs.nixlore.dev>
In-Reply-To: <356289@nixpkgs.nixlore.dev>
References: <356289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356289#issuecomment-2883175150
X-GitHub-Login: Emman-pip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Unfortunane that it probably causes runtime issues, in that case try packet tracer from unstable.
> 
> Quick one liner to imperatively run it from unstable (doesn't affect the system-wide installation of packet tracer):
> `NIXPKGS_ALLOW_UNFREE=1 nix run github:NixOS/nixpkgs/nixos-unstable#ciscoPacketTracer8 --impure --extra-experimental-features 'flakes nix-command'`
> 
> If that works, you can decleratively define packet tracer to be installed on your system from unstable, if you're unsure how to do that google it (include "channels" or "flakes" in the query, if you're unsure, by default NixOS is used with channels)
> 
> I believe in a week this will be backported to stable when you update your system

Thanks! That actually fixed it. This was actually my first time contacting a package maintainer like you. I'm glad I did. Thank you!
