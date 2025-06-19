From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS auto scrub service fails if a pool is already being scrubbed
Date: Thu, 19 Jun 2025 11:22:39 +0000
Message-ID: <361952.c2987716598@nixpkgs.nixlore.dev>
In-Reply-To: <361952@nixpkgs.nixlore.dev>
References: <361952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361952#issuecomment-2987716598
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It runs a scrub once per week. If the scrub takes a week, then perhaps it _should_ report a failure.

What's the scenario causing this?
