From: "skifli" <skifli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.dolphin: File associations do not work on window managers other than Plasma 6
Date: Sun, 11 Jan 2026 22:12:47 +0000
Message-ID: <409986.c3736074772@nixpkgs.nixlore.dev>
In-Reply-To: <409986@nixpkgs.nixlore.dev>
References: <409986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409986#issuecomment-3736074772
X-GitHub-Login: skifli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I see, all these fixes stopped working in 25.11.

I am on 25.11 and the fix still works for me:

> environment.etc."xdg/menus/applications.menu".source = "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";

Granted the fix was applied during 25.05 but after updating it hasn't broken.
