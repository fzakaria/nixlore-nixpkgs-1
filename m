From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] mcuboot-imgtool: 2.5.0 -> 2.5.2
Date: Fri, 11 Dec 2026 16:29:35 +0000
Message-ID: <596849.r6302398509@nixpkgs.nixlore.dev>
In-Reply-To: <596849@nixpkgs.nixlore.dev>
References: <596849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596849#pullrequestreview-6302398509
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff is identical to master #596785. Checks on x86_64-linux:
- nixpkgs-review: mcuboot-imgtool builds
- `imgtool version` prints 2.5.2; `imgtool --help` works
- `imgtool keygen -t ecdsa-p256` + `imgtool sign` + `imgtool verify` on a dummy binary: OK

Reviewed-by: otavio <otavio@users.noreply.github.com>
