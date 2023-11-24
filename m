From: "m5x" <m5x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm core dumps with budgie-desktop because of missing xwayland-allow-byte-swapped-clients in mutter gsettings schema
Date: Fri, 24 Nov 2023 01:35:37 +0000
Message-ID: <269446.c1825047945@nixpkgs.nixlore.dev>
In-Reply-To: <269446@nixpkgs.nixlore.dev>
References: <269446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269446#issuecomment-1825047945
X-GitHub-Login: m5x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I didn't know that. When I switched from gnome to budgie, I kept `gdm` and everything worked, so I kept it. I can confirm that if I use `lightdm`, everything works.
