From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ags (unstable): systemtray service not working (missing packages)
Date: Thu, 04 Jul 2024 10:20:58 +0000
Message-ID: <306446.c2208628939@nixpkgs.nixlore.dev>
In-Reply-To: <306446@nixpkgs.nixlore.dev>
References: <306446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306446#issuecomment-2208628939
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same here, there are 2 issues that came up, after missing libdbusmenu-gtk3 package, I was also missing `services.upower.enable = true;` and `gtk3` package. Still no icon theme, the default one is missing all of the example config icons. so also the `gnome.adwaita-icon-theme` package.
