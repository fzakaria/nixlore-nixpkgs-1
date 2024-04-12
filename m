From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamPackages.steam-fhsenv: fix IME issues
Date: Fri, 12 Apr 2024 21:03:29 +0000
Message-ID: <303571.c2052529371@nixpkgs.nixlore.dev>
In-Reply-To: <303571@nixpkgs.nixlore.dev>
References: <303571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303571#issuecomment-2052529371
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't cause a regression if one is not using an input method?

I'm pretty sure doesn't have any effect without an IME,
I started Steam without fcitx5, with `env GTK_IM_MODULE=xim steam` and tested a few games in my library (half-life, poly bridge and cs2) and got no issue so far.
