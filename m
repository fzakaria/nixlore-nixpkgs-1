From: "imxade" <imxade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: missing portals if autologin enabled
Date: Tue, 17 Jun 2025 09:32:53 +0000
Message-ID: <411781.c2979647912@nixpkgs.nixlore.dev>
In-Reply-To: <411781@nixpkgs.nixlore.dev>
References: <411781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411781#issuecomment-2979647912
X-GitHub-Login: imxade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you're using flakes, can you temporarily switch to `nixos-unstable` and test if the newer version of xdg-desktop-portals fixes it for you? I recall an issue with cosmic desktop portals being solved with that.

According to the OP, logging in via the greeter fixes the issue, so that may not be the problem

I suggest,

1. Comparing the output of env with and without autologin

2. Checking if the issue persist after removing all xdg-related options
