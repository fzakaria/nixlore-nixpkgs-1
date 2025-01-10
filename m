From: "crocuda" <crocuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: molly-guard does not intercept reboot/shutdown/halt/....
Date: Fri, 10 Jan 2025 18:43:31 +0000
Message-ID: <356218.c2583556562@nixpkgs.nixlore.dev>
In-Reply-To: <356218@nixpkgs.nixlore.dev>
References: <356218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356218#issuecomment-2583556562
X-GitHub-Login: crocuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue.
Quickly looking at molly-guard source code, I think its because of nixos being non fhs complient. I may be wrong. But I eventually came in the rush with a replacement software that does work: https://github.com/pipelight/boulette
