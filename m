From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender 4.3.2 crashes under certain conditions
Date: Wed, 01 Jan 2025 04:30:16 +0000
Message-ID: <369850.c2566841695@nixpkgs.nixlore.dev>
In-Reply-To: <369850@nixpkgs.nixlore.dev>
References: <369850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369850#issuecomment-2566841695
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot replicate. I tried, running Blender via Wayland on Sway: export default cube to obj, then import it, this was successful and everything seems normal.

You may wish to triage by using a simple OBJ as above, by running Blender via X11, and trying a different Wayland compositor.
