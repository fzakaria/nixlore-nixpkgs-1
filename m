From: "Kernald" <Kernald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad-unstable: update to 2024-03-10 and enabled tests
Date: Thu, 16 May 2024 12:18:41 +0000
Message-ID: <294911.c2115099057@nixpkgs.nixlore.dev>
In-Reply-To: <294911@nixpkgs.nixlore.dev>
References: <294911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294911#issuecomment-2115099057
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was hoping to switch from `openscad` to `openscad-unstable` on my Mac and just hit the dependency being Linux only issue mentioned above - but `clipper2` rather than `xorg.libXdmcp` (I suspect that it just happens to be the first one missing now, `xorg.libXdmcp` might be missing too).

I've never tried updating a package in nixpkgs and really have no idea where to start, but have a Mac (aarch64) and am willing to try things if I can help :-)
