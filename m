From: "Gurjaka" <Gurjaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.qtile: 0.29.0 -> 0.31.0 and python313Packages.qtile-extras: 0.29.0 -> 0.31.0
Date: Sat, 08 Feb 2025 15:07:10 +0000
Message-ID: <371737.c2645770652@nixpkgs.nixlore.dev>
In-Reply-To: <371737@nixpkgs.nixlore.dev>
References: <371737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371737#issuecomment-2645770652
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seems qtile was updateed by #375144 and I'm hitting the killed xwayland bug. not sure what the best solution would be now

thing is that was just a version update, and that pr didn't update dependencies I am surprised it even built, because my qtile won't, the xwayland bug is well known and qtile team is waiting for pywlroots update, but best thing would probably be to wait until qtile wayland backend rewrite in C is finished
