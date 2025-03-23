From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] SDL1: drop; update SDL_{image,mixer,net,ttf}
Date: Sun, 23 Mar 2025 11:38:50 +0000
Message-ID: <274836.c2746163308@nixpkgs.nixlore.dev>
In-Reply-To: <274836@nixpkgs.nixlore.dev>
References: <274836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274836#issuecomment-2746163308
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As `SDL_ttf` does not seem marked broken in the source (it is vulnerable to an issue irrelevant to some of the revdeps but maybe not all of them), it is probably `nixpkgs-review` collapsing all the «does not evaluate by default due to recorded problems» as «marked broken»
