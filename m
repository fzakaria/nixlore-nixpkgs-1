From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: add webrtc support on wayland
Date: Sun, 23 Jun 2024 10:39:00 +0000
Message-ID: <321710.c2184938327@nixpkgs.nixlore.dev>
In-Reply-To: <321710@nixpkgs.nixlore.dev>
References: <321710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321710#issuecomment-2184938327
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it doesn't work for me and this PR solves it, I apologize for making assumptions about the Flatpak.
While I can definitely confirm that this PR solves my issue (as I wouldn't make a PR for any other reason) it seems true that the issue may not be what it seems, and I may need help figuring it out.
Here some information:
- I use hyprland which comes with its own xdg portal
- When I click the screen share button on vesktop it opens the source picker from the  xdg portal as expected.
- When I chose a source nothing happens (vesktop doesn't start screen share as if I never pressed the button)
- The button becomes unresponsive until I restart vesktop

To me, this all seems like venmic may be crashing.

All this does not happen when enabling the Flag in my PR.
 
Should I make an issue instead? I can do with an overlay for now.
