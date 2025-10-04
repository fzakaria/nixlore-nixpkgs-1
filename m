From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/clamav: add ClamAV on-access scanner support
Date: Sat, 04 Oct 2025 11:02:47 +0000
Message-ID: <375635.r3301734976@nixpkgs.nixlore.dev>
In-Reply-To: <375635@nixpkgs.nixlore.dev>
References: <375635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375635#pullrequestreview-3301734976
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for the PR! I was looking for a module to use `clamonacc`.
I think everything is in order aside from the fact that we might restrict the permission on the socket.
It would make sense to add a nixos test that repeats your manual testing, but it can be done in a following PR tbf
