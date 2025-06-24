From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux: black screen/freeze after wake up from hibernate on amdgpu/framework laptop 13
Date: Tue, 24 Jun 2025 16:58:25 +0000
Message-ID: <413932.c3001216667@nixpkgs.nixlore.dev>
In-Reply-To: <413932@nixpkgs.nixlore.dev>
References: <413932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413932#issuecomment-3001216667
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, @DaRacci, based on the timing, that's https://gitlab.freedesktop.org/drm/amd/-/issues/4238. I believe this has been fixed in kernel `6.12.33`, and nixos 25.05/unstable both have `6.12.34`. I haven't personally tested, but I think this issue is resolved.
