From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Thu, 22 Feb 2024 15:09:54 +0000
Message-ID: <286522.c1959652148@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1959652148
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> xdg-desktop-portal-kde automatically pulls in kpipewire, which then pulls in libpipewire. It's very unlikely that what you did actually changed anything.

That was the only thing i changed to get it to work.

On the other hand, it stopped working after a restart, and is now half working after removing the overlays so I have no clue what's happening now :laughing: 

EDIT: Updated to the latest beta nvidia driver and set fbdev=1 in the kernel parameters and everything seems to be working ok now.
