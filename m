From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: remove useXWayland option
Date: Sat, 05 Apr 2025 11:14:39 +0000
Message-ID: <395817.c2780667589@nixpkgs.nixlore.dev>
In-Reply-To: <395817@nixpkgs.nixlore.dev>
References: <395817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2780667589
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with @GetPsyched on the xwayland path pollution being a nit and a bigger priority being fixing the cache miss. Let's get this merged before #396131 or it would become pointless.

I wouldn't say it becomes pointless, merging this would mean that Hydra would only ever have to build `cosmic-comp` once rather than twice once the other PR is merged
