From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] devmode: refactor, modernize
Date: Wed, 18 Jun 2025 15:12:18 +0000
Message-ID: <409766.c2984634266@nixpkgs.nixlore.dev>
In-Reply-To: <409766@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766#issuecomment-2984634266
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it doesn't show output of nix-build -v, does it

You are right... Live build log was super easy to implement here, so just did it right now. I used `tee` so now you get it both on the terminal as well as on the error page. Works nicely at least when I modify a nixos module when `devmode`'ing the nixos manual...
