From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add a name option to all systemd units
Date: Mon, 22 Apr 2024 14:43:02 +0000
Message-ID: <297726.r2014974253@nixpkgs.nixlore.dev>
In-Reply-To: <297726@nixpkgs.nixlore.dev>
References: <297726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297726#pullrequestreview-2014974253
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Is there an example in nixpkgs that would benefit from this

i think there is a good argument to move every `wants`, etc... over to this - so for examples see almost every single file under [nixos/modules/services](https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/services) - at least i think that is what @r-vdp is trying to get at here :+1:

> Maybe the acme module

less useful here because of `systemd` templates (if memory serves me correctly), though still useful because of previous point


---

i scanned over the implementation and everything looked good, though i didn't go in depth... so take my "approval" as more of a "i support this idea and appreciate you doing this :+1:"

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
