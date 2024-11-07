From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zellij: 0.40.1 -> 0.41.1
Date: Thu, 07 Nov 2024 15:39:49 +0000
Message-ID: <353630.c2462557026@nixpkgs.nixlore.dev>
In-Reply-To: <353630@nixpkgs.nixlore.dev>
References: <353630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353630#issuecomment-2462557026
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does 0.41.1 work without 21de802c9f23bb75a02a737aaf928200c10fba3d and did we not need it before the version bump? Otherwise that should probably be squashed into the first commit if it's unique to the version bump to avoid a commit that technically is breaking a package (Doesn't truly matter, just a nit to think about for atomic commits.). Otherwise, LGTM.
