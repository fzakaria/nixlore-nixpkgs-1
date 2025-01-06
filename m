From: "ken-matsui" <ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabinpkg: 0.10.1 -> 0.11.0, renamed from poac
Date: Mon, 06 Jan 2025 02:18:14 +0000
Message-ID: <371042.c2572070196@nixpkgs.nixlore.dev>
In-Reply-To: <371042@nixpkgs.nixlore.dev>
References: <371042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371042#issuecomment-2572070196
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your review.

> Also fwiw it seems like the build is still producing a binary called `poac`, not `cabin`?

It should produce `cabin`, not `poac`. I guess this is because I forgot to update the SHA 256, fixed it with the new commit.
