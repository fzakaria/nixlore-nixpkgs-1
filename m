From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `canberra-boot` and systemd services are missing from `libcanberra`
Date: Tue, 09 Jul 2024 20:02:44 +0000
Message-ID: <322774.c2218607845@nixpkgs.nixlore.dev>
In-Reply-To: <322774@nixpkgs.nixlore.dev>
References: <322774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322774#issuecomment-2218607845
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI it'll take a couple of weeks to end up in unstable (you can follow https://nixpk.gs/pr-tracker.html?pr=322776 for the progress), and you'll then have to add it to `systemd.packages` as well, but it should work at that point.
