From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: enabled wayland support
Date: Tue, 23 Apr 2024 21:04:21 +0000
Message-ID: <301944.c2073441380@nixpkgs.nixlore.dev>
In-Reply-To: <301944@nixpkgs.nixlore.dev>
References: <301944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301944#issuecomment-2073441380
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the mistake, I used `++` instead of `+`. I fixed it now.

Edit: turns out already merged. That said, @wegank https://github.com/NixOS/nixpkgs/commits?author=wegank it seems that the checks are failing, but it's still eval-ing the previous commit? Also, testing the current warp-terminal with `waylandSupport = false` doesn't launch on wayland -- I'm unsure if it's an upstream issue yet because there are reports of it not working https://github.com/warpdotdev/Warp/issues/4810, but it's for the same date but +1 version. I don't have the time to debug this right now, so should I make a PR to revert the wayland commit?
