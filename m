From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sway: disable enableRealtime by default and remove nonworking patch
Date: Sat, 04 Nov 2023 11:59:06 +0000
Message-ID: <265358.c1793423975@nixpkgs.nixlore.dev>
In-Reply-To: <265358@nixpkgs.nixlore.dev>
References: <265358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265358#issuecomment-1793423975
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good. You can also add to the description something like "it currently relies on the security wrappers infrastructure, which [list caveats here], you could instead configure `rtprio` using `security.pam.loginLimits` without having to worry about those caveats" maybe with an example.
> Well, I don't care much, looks good.

We could simply reimplement the option using rtprio if so. Not sure why to overly complicate the description if we want to recommend another solution.
