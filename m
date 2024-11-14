From: "PaulDance" <PaulDance@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ast-grep: 0.28.1 -> 0.30.0
Date: Thu, 14 Nov 2024 13:47:24 +0000
Message-ID: <355839.c2476400475@nixpkgs.nixlore.dev>
In-Reply-To: <355839@nixpkgs.nixlore.dev>
References: <355839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355839#issuecomment-2476400475
X-GitHub-Login: PaulDance
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it might have just been slow

That seems unlikely to me: the [logs](https://nixpkgs-update-logs.nix-community.org/ast-grep/) show it ran with a rather consistent pace, most of the time every 7~15 days, while the latest run was ~40 days ago with multiple updates since. Could it be that your manual update disabled it somehow for the package? Or some change in the bot itself?
