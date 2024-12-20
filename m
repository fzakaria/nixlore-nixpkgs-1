From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape crashes on start-up when wacom tablet is plugged
Date: Fri, 20 Dec 2024 13:13:35 +0000
Message-ID: <365168.c2556980324@nixpkgs.nixlore.dev>
In-Reply-To: <365168@nixpkgs.nixlore.dev>
References: <365168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365168#issuecomment-2556980324
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well...I'm relatively new to NixOS, I mean I don't know if Inkscape-1.4 is finally going to make its way into 24.11 or will it debut later into 25.05 (how can this be known?).

Every six months a new stable branch (the next one is 25.05) is forked off of the unstable branch. So if we don't backport the Inkscape-1.4 update to 24.11, it will never be in 24.11, only in 25.05.

I made a PR to backport the update to 24.11: #366809.
But it may not qualify for backporting.
