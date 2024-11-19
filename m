From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] dotnet: november 2024 upgrades and infrastructure changes
Date: Tue, 19 Nov 2024 00:21:45 +0000
Message-ID: <355753.c2484446652@nixpkgs.nixlore.dev>
In-Reply-To: <355753@nixpkgs.nixlore.dev>
References: <355753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355753#issuecomment-2484446652
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably a good idea.  Do you have a log of the failure you could attach to it?

Might have deleted it, but nothing `nix-collect-garbage -d` and `nix build .#pre-commit` in loop cannot solve.
I'll try to reproduce if I cannot find it and open the issue.
