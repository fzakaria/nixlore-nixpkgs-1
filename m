From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] How to use linter (`nixf`) to standardize the usage of `with`?
Date: Sun, 28 Jul 2024 09:10:03 +0000
Message-ID: <330563.c2254406763@nixpkgs.nixlore.dev>
In-Reply-To: <330563@nixpkgs.nixlore.dev>
References: <330563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330563#issuecomment-2254406763
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`let inherit (lib.kernel) option yes no;` seems okay‐ish in that case. Although I’d rather just ban `with` entirely with no exceptions, so my opinions can’t be trusted here.
