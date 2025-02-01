From: "Subserial" <Subserial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender 4.3.2 crashes under certain conditions
Date: Sat, 01 Feb 2025 07:30:14 +0000
Message-ID: <369850.c2628828887@nixpkgs.nixlore.dev>
In-Reply-To: <369850@nixpkgs.nixlore.dev>
References: <369850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369850#issuecomment-2628828887
X-GitHub-Login: Subserial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am affected by this too, Blender is crashing with `GHOST_ASSERT failed: Non-scroll events must have a time-stamp` when I import an OBJ, always. It also happened in the import file select menu once.

Hyprland 0.46.2
NixOS 25.05.20250129.9d3ae80 (Warbler)
