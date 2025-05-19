From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlton: 20210117 -> 20241230
Date: Mon, 19 May 2025 22:01:16 +0000
Message-ID: <408460.c2892389878@nixpkgs.nixlore.dev>
In-Reply-To: <408460@nixpkgs.nixlore.dev>
References: <408460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408460#issuecomment-2892389878
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed I do not have any Apple devices. I am OK with marking `mlton` as broken on those devices. It looks like the failures are due to slight differences in expected results when testing certain floating-point operations - arguably the upstream mlton test suite is too sensitive. Perhaps we could just disable the checkPhase on Darwin.
