From: "orvitpng" <orvitpng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Wed, 08 Jan 2025 07:23:31 +0000
Message-ID: <369915.c2576917960@nixpkgs.nixlore.dev>
In-Reply-To: <369915@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#issuecomment-2576917960
X-GitHub-Login: orvitpng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scratch the part about missing `gamemode` support on PrismLauncher, I had a misunderstanding in how gamemode worked and couldn't get support to work for me in my environment. However, PrismLauncher does still lack support for MangoHUD as far as I'm aware, I assume this is because it does require some level of hack (just on a side tangent, it took me longer than it should've to figure out why MangoHUD wasn't being found by passing the `mangohud` package). MangoHUD support has been added.
