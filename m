From: "RMTT" <RMTT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Thu, 18 Jul 2024 02:55:47 +0000
Message-ID: <322970.c2235204810@nixpkgs.nixlore.dev>
In-Reply-To: <322970@nixpkgs.nixlore.dev>
References: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2235204810
X-GitHub-Login: RMTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, I added a more extensive configuration, and the popup no longer happens. Also, no sharing happens either. And it still crashes when trying to open the notes. I will likely have to continue to use it within my browser.

Maybe screenshare broken is related to your desktop environment or gpu? it works in plasma 6 with intel graphics.

> And it still crashes when trying to open the notes

Try https://github.com/NixOS/nixpkgs/pull/327271
