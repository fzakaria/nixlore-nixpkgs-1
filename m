From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: licenses: composite licenses
Date: Sun, 15 Sep 2024 11:35:46 +0000
Message-ID: <283706.c2351550577@nixpkgs.nixlore.dev>
In-Reply-To: <283706@nixpkgs.nixlore.dev>
References: <283706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283706#issuecomment-2351550577
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should just encode full SPDX expressions, like basically every other distro is moving to. The lack of `OR` right now is particularly annoying. Then we can implement logic based on evaluating those, right? Someone may have even written down algorithms for that.

The partial case is just `A OR (A AND B)`.
