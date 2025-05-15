From: "samhatter" <samhatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-desktop: adding StartupWMClass to .desktop file
Date: Thu, 15 May 2025 03:24:57 +0000
Message-ID: <407151.c2882119806@nixpkgs.nixlore.dev>
In-Reply-To: <407151@nixpkgs.nixlore.dev>
References: <407151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407151#issuecomment-2882119806
X-GitHub-Login: samhatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
I am adding this change because the desktop entry for plex-desktop does not have the StartupWMClass parameter, which causes gnome desktop to behave oddly. I initially just piggybacked off of your existing logic to modify the original desktop entry but I agree that your solution is more elegant so I pushed that over my previous solution. Thank you for reviewing my PR, I am somewhat unfamiliar with nix packaging but I just wanted the app to behave properly in my desktop.
