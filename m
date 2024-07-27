From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uwsm: 0.17.0 -> 0.17.2, fix paths and deps by wrapping the binaries
Date: Sat, 27 Jul 2024 05:48:26 +0000
Message-ID: <330245.c2253789181@nixpkgs.nixlore.dev>
In-Reply-To: <330245@nixpkgs.nixlore.dev>
References: <330245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330245#issuecomment-2253789181
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I would've liked it if you could've waited maybe a bit longer before opening this PR, as my main goal was to first create a solid flake and shake all of the bugs out before pushing it into nixpkgs. Ideally, while discussing possible upstream changes and learning from other Nixpkgs Wayland modules. :/

I'll mark it as draft then, thanks.

> Second, if you copy my patches and request a review from me, it has a bitter taste since you only add yourself as the maintainer & do not add me as a co-author to the init commit.

Sorry, I did not know about your patches and your work when "`init`ing" `uwsm` package. I'll add you as a co-maintainer here (was waiting for bit of a response on your side).

> But moving on. Please have a look at my `draft` branch on [uwsm-nix](https://github.com/kai-tub/uwsm-nix/tree/draft). I have added NixOS module tests in `flake.nix` that check if hyprland, sway & wayfire correctly boot.

Sure.
