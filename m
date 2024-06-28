From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] displaylink: 5.8.0-63.33 -> 6.0.0-24
Date: Fri, 28 Jun 2024 00:17:34 +0000
Message-ID: <317292.r2146730839@nixpkgs.nixlore.dev>
In-Reply-To: <317292@nixpkgs.nixlore.dev>
References: <317292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317292#pullrequestreview-2146730839
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This also builds and runs for me on `aarch64-linux`.  Thank you!

FWIW: after updating NixOS sometime in the past couple weeks, I encountered a severe (unusable) lag on my external monitor, which I can only use via a DisplayLink hub.  I am running GNOME Desktop via `nixos-unstable` on a MacBook Air M2 (https://github.com/tpwrules/nixos-apple-silicon/).  Unfortunately for me, updating to DisplayLink 6.0.0-24 did not resolve the issue, so it's probably related to my configuration.

Reviewed-by: montchr <montchr@users.noreply.github.com>
