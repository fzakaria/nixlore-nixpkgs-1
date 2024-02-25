From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic-rs: add systemd files
Date: Sun, 25 Feb 2024 12:56:40 +0000
Message-ID: <291353.r1899672676@nixpkgs.nixlore.dev>
In-Reply-To: <291353@nixpkgs.nixlore.dev>
References: <291353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291353#pullrequestreview-1899672676
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't you think we need to patch them?

They have a hardcoded `/usr/bin/rustic` in the `ExecStart`.
