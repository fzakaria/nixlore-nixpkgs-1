From: "dr460nf1r3" <dr460nf1r3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Thu, 19 Sep 2024 15:59:10 +0000
Message-ID: <285941.c2361414873@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2361414873
X-GitHub-Login: dr460nf1r3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are likely missing DOTNET_ROOT env var.
I sadly didn't get to make the PR yet, real life happens. I already started though, using the existing godot_4 as base / overrides.

If you want a working app right now, either use the Nyx overlay linked above or copy it's code to build your own version. It has all the necessary stuff like env vars and paths set (try with `nix run github:chaotic-cx/nyx/nyxpkgs-unstable#godot_4-mono`)
