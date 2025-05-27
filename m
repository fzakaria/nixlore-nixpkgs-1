From: "SpiderUnderUrBed" <SpiderUnderUrBed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/Plasma6 Screenshare Portal is not avalible on KDE for wayland (and other applications)
Date: Tue, 27 May 2025 08:09:34 +0000
Message-ID: <407809.c2911583517@nixpkgs.nixlore.dev>
In-Reply-To: <407809@nixpkgs.nixlore.dev>
References: <407809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407809#issuecomment-2911583517
X-GitHub-Login: SpiderUnderUrBed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nick1296 Your fix did work! Screenshare now works on my system. I will leave this issue open until xdg portals 1.20.3 is merged (updating 1.20.0), and a following PR is made that fixes this issue, as mentioned in the bug you linked, the issue where home manager overwrites the xdg portal directory where kde plasma would also put their portals, so a pr which will probably set a different xdg data dir for home-manager,  or something similar.
