From: "iggyZiggy" <iggyZiggy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] immersed-vr: version update to 10.2.1
Date: Mon, 15 Apr 2024 10:08:35 +0000
Message-ID: <299955.c2056450659@nixpkgs.nixlore.dev>
In-Reply-To: <299955@nixpkgs.nixlore.dev>
References: <299955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299955#issuecomment-2056450659
X-GitHub-Login: iggyZiggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like the last 2 updates made improvements on GNOME but it broke on Hyprland, for me at least. Now i get the:
`GDBUS.Error:org.freedesktop.portal.Error.InvalidArgument: Unavailable cursor mode 4`
and after connecting to agent, screen doesn't show up. For anyone else having the same problem, last working version is 10.11.1 and can be run with:
`nix-shell -p appimage-run`
`appimage-run Immersed-x86_64.AppImage`
as a workaround, older working image can be downloaded from wayback machine, 10.11.1 was released on 03/21/2024
and 10.2.0 on 04/10/2024
