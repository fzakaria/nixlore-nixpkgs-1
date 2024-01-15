From: "robsmith11" <robsmith11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sweet Home 3D not starting
Date: Mon, 15 Jan 2024 06:36:02 +0000
Message-ID: <270010.c1891389828@nixpkgs.nixlore.dev>
In-Reply-To: <270010@nixpkgs.nixlore.dev>
References: <270010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270010#issuecomment-1891389828
X-GitHub-Login: robsmith11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to mention, to avoid getting terrible performance (< 1 fps), I also had to set
```JAVA_TOOL_OPTIONS="-Dcom.eteks.sweethome3d.j3d.useOffScreen3DView=true"```
Not sure if it's needed for others.  Maybe related to my using Wayland/Sway.

I also have to use `_JAVA_AWT_WM_NONREPARENTING=1` to get the window displayed properly, but that's a common issue for most Java apps and tiling windowing managers.
