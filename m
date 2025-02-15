From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresql: 13.18 -> 13.20, 14.15 -> 14.17, 15.10 -> 15.12, 16.6 -> 16.8, 17.2 -> 17.4
Date: Sat, 15 Feb 2025 11:20:00 +0000
Message-ID: <382282.c2660876735@nixpkgs.nixlore.dev>
In-Reply-To: <382282@nixpkgs.nixlore.dev>
References: <382282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382282#issuecomment-2660876735
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a commit for the `postgresqlTestHook` issue, then we can try it out right here.

I decided to not fix up the VM tests (they will also build for `postgresqlForTests` right now) since this will resolve itself when the next staging cycle lands on master.
