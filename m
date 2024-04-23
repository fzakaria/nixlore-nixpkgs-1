From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw: 3.3.10 -> 3.4
Date: Tue, 23 Apr 2024 11:34:12 +0000
Message-ID: <293296.c2072063355@nixpkgs.nixlore.dev>
In-Reply-To: <293296@nixpkgs.nixlore.dev>
References: <293296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293296#issuecomment-2072063355
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (but the `65548: Wayland: The platform does not support setting the cursor position` error appears in the logs whenever I open any of the GUI elements like the inventory). Looks like the minecraft version of `glfw-wayland` that's currently in nixpkgs is actually old and [hasn't had the patch needed to make the cursor position work properly](https://github.com/Admicos/minecraft-wayland/pull/56).

To anyone who may concern, I opened #306264 to update `glfw-wayland-minecraft` to glfw 3.4 with that set-cursor-position patch applied.
