From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Fri, 01 Mar 2024 18:43:37 +0000
Message-ID: <286522.c1973736423@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1973736423
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I noticed is that Application Launcher does not show new applications I recently installed. Applications that I recently uninstalled still show up with blank icons, clicking them does not work obviously.

> I just noticed kmail was not installed so I added it to my nix config and rebooted. But it still does not show up in the application menu.

I'm experiencing the same (or a similar) problem. For me, newly installed apps show up, but apps that have changed (pointed to a new path in the nix store) don't change in the app launcher.
