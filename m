From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 9.2.1 -> 9.2.2
Date: Fri, 04 Apr 2025 12:01:15 +0000
Message-ID: <395866.r2742751563@nixpkgs.nixlore.dev>
In-Reply-To: <395866@nixpkgs.nixlore.dev>
References: <395866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395866#pullrequestreview-2742751563
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

passes UEFI tests on x86_64 and aarch64, will run BIOS tests against #391368 when I'm home -- I doubt they will cause any issues as the BIOS tests and UEFI tests use the same limine config, can be merged without blocking on me.

Reviewed-by: lzcunt <lzcunt@users.noreply.github.com>
