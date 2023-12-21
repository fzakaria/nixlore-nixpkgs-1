From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] openbb-terminal: init at 3.2.4
Date: Thu, 21 Dec 2023 17:20:27 +0000
Message-ID: <274139.c1866675236@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139#issuecomment-1866675236
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer I'm having trouble replicating. I've run through this PR on 23.11 (aarch64) and am building it with `nixpkgs-review`, and I see the window pop-up with search results for stocks. Obviously, this isn't a 1:1 replication, so I still have some things that I can do to track this down.

I'm going to try on 23.05 next, and while I do that, to confirm how are you building this PR, are you using `nix-build`, `nixpkgs-review` or some other way?

Could you also provide a screenshot of what you are seeing?

Thanks again :)
