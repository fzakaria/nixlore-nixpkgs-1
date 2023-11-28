From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] moonlander: drop
Date: Tue, 28 Nov 2023 21:24:55 +0000
Message-ID: <270527.c1830772193@nixpkgs.nixlore.dev>
In-Reply-To: <270527@nixpkgs.nixlore.dev>
References: <270527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270527#issuecomment-1830772193
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at Hydra

Last successful build 2023-10-21 21:55:31 	First broken build 2023-11-16 23:46:21 	This build 2023-11-21 15:08:47
Succeeded[build 239073895](https://hydra.nixos.org/build/239073895) 	Failed[build 241077856](https://hydra.nixos.org/build/241077856) 	Failed[build 241775011](https://hydra.nixos.org/build/241775011)

First broken build was 2023-11-16, I think I would defer to figsoda suggestion of marking as broken on 23.11 rather than removal since the removal would normally not be backportable.
