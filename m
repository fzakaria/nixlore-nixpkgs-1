From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: missing portals if autologin enabled
Date: Wed, 18 Jun 2025 21:53:33 +0000
Message-ID: <411781.c2985796751@nixpkgs.nixlore.dev>
In-Reply-To: <411781@nixpkgs.nixlore.dev>
References: <411781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411781#issuecomment-2985796751
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you're using flakes, can you temporarily switch to `nixos-unstable` and test if the newer version of xdg-desktop-portals fixes it for you? I recall an issue with cosmic desktop portals being solved with that.

Yeah indeed, after switching to `unstable` I'm able to access the portals after a reboot again.
