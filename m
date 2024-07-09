From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fprintd: 1.94.2 -> 1.94.3, python312Packages.pypamtest 1.1.3 -> 1.1.5, fix build issues
Date: Tue, 09 Jul 2024 05:07:13 +0000
Message-ID: <325196.c2216534385@nixpkgs.nixlore.dev>
In-Reply-To: <325196@nixpkgs.nixlore.dev>
References: <325196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325196#issuecomment-2216534385
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So when can I build my system again and how can I get this to bypass? I removed all of everything relating to fprintd from my config but it still wont build because of this. Can I force it to build from this commit even if the hydra will take another month to fix itself?

Can you paste your build/error log?

How do you build your system? `configuration.nix` or `flake.nix`?
Do you use unstable?

You could use an overlay with an override of the fix, or (if you use flakes) add an input of the commit and use that as an overlay.
Also, I don't believe it will take that long to reach the unstable channel
