From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Thu, 17 Apr 2025 18:16:59 +0000
Message-ID: <391574.c2813711628@nixpkgs.nixlore.dev>
In-Reply-To: <391574@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#issuecomment-2813711628
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe that's why specifying a seat is necessary? Try specifying a seat as an extra argument.


There is a bandaid fix so kmscon can free the GPU but that would require wrapping every single binary that will have to access the GPU (wrap Plasma, GNOME, Sway, Hyprland, etc.). Even then performance isn't guaranteed.
