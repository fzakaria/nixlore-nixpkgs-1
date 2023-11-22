From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.qiskit-terra: fix cargo deps hash
Date: Wed, 22 Nov 2023 13:49:02 +0000
Message-ID: <269188.c1822808110@nixpkgs.nixlore.dev>
In-Reply-To: <269188@nixpkgs.nixlore.dev>
References: <269188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269188#issuecomment-1822808110
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @mweinelt who introduced the "regression" (if it can even be called one since it's `broken = true` anyway)

(I noticed because my vendored deps scanner is not ignoring `broken` packages at the moment. This seems worth fixing regardless...)
