From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses.eclipse-platform: 4.35 -> 4.36
Date: Tue, 24 Jun 2025 22:10:22 +0000
Message-ID: <416135.c3002026146@nixpkgs.nixlore.dev>
In-Reply-To: <416135@nixpkgs.nixlore.dev>
References: <416135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416135#issuecomment-3002026146
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My apologies, it was due to an unrelated nixpkgs update after I'd rebuilt eclipse.  `rm -rf ~/.eclipse/org.eclipse.platform_4.36/` fixed the icon (and a few other issues).  (I'm aware of this general problem, wherein eclipse will "capture" some store paths in these directories, which after an update and/or a `nix-gc` can lead to various odd problems in the IDE.  I don't have any great ideas for how to solve it though.)

Anyway, I got some heavier usage in today, and didn't notice any problems.
