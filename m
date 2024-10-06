From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smlnj: 110.95 -> 110.99.6.1
Date: Sun, 06 Oct 2024 21:59:06 +0000
Message-ID: <329975.c2395599917@nixpkgs.nixlore.dev>
In-Reply-To: <329975@nixpkgs.nixlore.dev>
References: <329975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329975#issuecomment-2395599917
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although the call to `Time.now` is in a specific file (base/system/smlnj/internal/version.template), that code is ran by the boot file which is downloaded as binary. I can try to get a change made upstream but it will take time, and the existing nixpkgs derivation has this same issue, so I do not think it should block merging.
