From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: work around https://github.com/FreeCAD/FreeCAD/issues/10514
Date: Sat, 09 Nov 2024 10:16:45 +0000
Message-ID: <346740.c2466160004@nixpkgs.nixlore.dev>
In-Reply-To: <346740@nixpkgs.nixlore.dev>
References: <346740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346740#issuecomment-2466160004
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm still getting this on current `nixos-unstable` with `freecad-wayland` (on sway) which should include this workaround

deftdawg's workaround mentioned [here](https://github.com/FreeCAD/FreeCAD/issues/10514#issuecomment-2439839079) (and launching FreeCAD from the same shell i did that in) indeed got rid of the spam and made FreeCAD usable
