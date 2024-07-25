From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxguitar: 1.5.5 -> 1.6.3
Date: Thu, 25 Jul 2024 20:41:42 +0000
Message-ID: <329133.c2251359431@nixpkgs.nixlore.dev>
In-Reply-To: <329133@nixpkgs.nixlore.dev>
References: <329133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329133#issuecomment-2251359431
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 329133` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tuxguitar

tuxguitar builds fine, but the binary doesn't run correctly.
When I run `./bin/tuxguitar`, tuxguitar splash screen doesn't open.

I have only a few warning lines in the logs: https://pastebin.com/LYs3EF85
