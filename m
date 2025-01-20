From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stp: 2.3.3 -> 2.3.4; fix tests; fix aarch64 compatibility; fix Python bindings; fix Darwin compatibility
Date: Mon, 20 Jan 2025 01:52:55 +0000
Message-ID: <348447.c2601164475@nixpkgs.nixlore.dev>
In-Reply-To: <348447@nixpkgs.nixlore.dev>
References: <348447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348447#issuecomment-2601164475
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working with upstream on it, but found the source of the infinite loop in tests on aarch64 community builder.
