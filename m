From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: 1.23.5 -> 1.23.6
Date: Sat, 25 Nov 2023 02:16:14 +0000
Message-ID: <269556.r1748593451@nixpkgs.nixlore.dev>
In-Reply-To: <269556@nixpkgs.nixlore.dev>
References: <269556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269556#pullrequestreview-1748593451
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs fine for me when applied against `master`, including building all `passthru.tests` (at least the ones that eval) on x86_64-linux, aarch64-linux, x86_64-darwin, aarch64-darwin

Ofborg failures seems to be either transient or unrelated staging build failures

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
