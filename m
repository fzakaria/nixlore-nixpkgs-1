From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: fix x86_64-darwin build
Date: Sat, 10 Feb 2024 13:50:50 +0000
Message-ID: <283514.c1937012173@nixpkgs.nixlore.dev>
In-Reply-To: <283514@nixpkgs.nixlore.dev>
References: <283514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283514#issuecomment-1937012173
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As the package now consistently uses `darwin.apple_sdk_11_0` instead of `darwin.apple_sdk` (which is 10.12 on x86_64-darwin, 11.0 on aarch64-darwin), `UserNotifications` always exists.

Good point. Thanks for the explanation.

I will test the current patched version on Monday and then report here if everything works (which I would expect).
