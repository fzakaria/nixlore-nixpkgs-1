From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2023-04-10 -> nightly-2024-02-09
Date: Fri, 02 Feb 2024 20:37:27 +0000
Message-ID: <282460.c1924662660@nixpkgs.nixlore.dev>
In-Reply-To: <282460@nixpkgs.nixlore.dev>
References: <282460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282460#issuecomment-1924662660
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahhh, I can explain: All of my machines are Wayland-based, so I simply didn't notice. If I run `WAYLAND_DISPLAY= nix run .#ruffle` I can immediately reproduce when running under XWayland. Sorry, I'll have to remember that next time I update Ruffle.

I'll take a look at this on the weekend.
