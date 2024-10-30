From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: add wlr portal back with mkDefault
Date: Wed, 30 Oct 2024 08:54:16 +0000
Message-ID: <352193.c2446224955@nixpkgs.nixlore.dev>
In-Reply-To: <352193@nixpkgs.nixlore.dev>
References: <352193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352193#issuecomment-2446224955
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of the bug in `x-d-p-gtk` mentioned in https://github.com/NixOS/nixpkgs/pull/348792, re-introducing `wlr` as `default` will break Firefox idle inhibit again. What I'd like to understand is: Does removing `wlr` from `default` break anything for anyone?
