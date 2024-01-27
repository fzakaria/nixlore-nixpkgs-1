From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sweet Home 3D not starting
Date: Sat, 27 Jan 2024 20:43:52 +0000
Message-ID: <270010.c1913330817@nixpkgs.nixlore.dev>
In-Reply-To: <270010@nixpkgs.nixlore.dev>
References: <270010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270010#issuecomment-1913330817
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this issue with a Nvidia card. For me, `nixGL` was needed (with [this](https://github.com/nix-community/nixGL/pull/152) patch).

I also needed `JAVA_TOOL_OPTIONS="-Dcom.eteks.sweethome3d.j3d.useOffScreen3DView=true"`. `_JAVA_AWT_WM_NONREPARENTING=1` and `LIBGL_DRIVERS_PATH` didn't seem needed (or give noticable changes).
