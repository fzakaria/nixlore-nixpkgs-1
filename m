From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 4.3.2 -> 4.4.0
Date: Sat, 22 Mar 2025 16:21:10 +0000
Message-ID: <391594.c2745340563@nixpkgs.nixlore.dev>
In-Reply-To: <391594@nixpkgs.nixlore.dev>
References: <391594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391594#issuecomment-2745340563
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's exactly the glitch I am seeing on the Sculpting workspace.

I also found an additional detail in the flashing icon glitch: it is the last icon of the tool menu to the left. When the tools are hidden (e.g. by pressing `T`) it does not appear.

I can confirm both glitches on `4.3.2` and `4.4.0`, on Wayland and X11, on NixOS and on Garuda, on system packages and the official binary package from blender.org. But neither macOS nor Windows seem to be affected.
I only had a brief look at upstream issues and could not find something, so if tomorrow is a rainy day as predicted, I'll open upstream issues for both.
