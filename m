From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-generate-config: correct search command
Date: Fri, 15 Dec 2023 15:10:36 +0000
Message-ID: <270703.c1858035057@nixpkgs.nixlore.dev>
In-Reply-To: <270703@nixpkgs.nixlore.dev>
References: <270703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270703#issuecomment-1858035057
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -qaP` doesn't work for me
(`error: function 'anonymous lambda' called without required argument 'config'` pointing to musnix)
and according to my friend who pointed out this issue it misses some packages (e.g.: `qdirstat`)

and despite internet access being basically required for NixOS and Nixpkgs providing a browser capable of displaying it
i don't like the idea of the only competent search we recommend not working from the terminal
(web search the same problem of nixpkgs mismatch, but indeed seems worth mentioning)
