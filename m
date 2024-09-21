From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add postgresql wal2json test
Date: Sat, 21 Sep 2024 11:27:04 +0000
Message-ID: <315095.r2319721765@nixpkgs.nixlore.dev>
In-Reply-To: <315095@nixpkgs.nixlore.dev>
References: <315095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315095#pullrequestreview-2319721765
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM for now.
If the output format changes at some point, I'll insist on another testing strategy though (i.e. no plaintext diff, but a check of the JSON lines).

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
