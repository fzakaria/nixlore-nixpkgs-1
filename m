From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: Use valkey package by default
Date: Fri, 21 Jun 2024 14:15:33 +0000
Message-ID: <315557.r2132765272@nixpkgs.nixlore.dev>
In-Reply-To: <315557@nixpkgs.nixlore.dev>
References: <315557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315557#pullrequestreview-2132765272
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Long-term the users should choose on their own, which service they replace redis with, since there is not one single successor project, and in the future redis, redict and valkey will very likely diverge to a point where they are not drop-ins for another it might be necessary to run both on one machine.
Consider something like I initially attempted when I added redict: https://github.com/NixOS/nixpkgs/commit/aed7744d1ad452368c4dae0b704d297674322c67#diff-5c454cebbf2adf0ddb06f9c5504c428d14173ec4b8103172186da942f05fd5c2R307 (did not get any feedback from redis maintainers or anyone really, so I removed that commit from that PR)
