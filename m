From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brscan5's udev rule contains deprecated key "SYSFS"
Date: Sun, 04 Aug 2024 19:18:50 +0000
Message-ID: <332307.c2267641795@nixpkgs.nixlore.dev>
In-Reply-To: <332307@nixpkgs.nixlore.dev>
References: <332307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332307#issuecomment-2267641795
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably need the `scanner` and possibly `lp` group as stated in the desc for `hardware.sane.enable`
