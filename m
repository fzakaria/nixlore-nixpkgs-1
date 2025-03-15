From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verapdf: 1.26.4 -> 1.26.5
Date: Sat, 15 Mar 2025 13:59:35 +0000
Message-ID: <390112.c2726574258@nixpkgs.nixlore.dev>
In-Reply-To: <390112@nixpkgs.nixlore.dev>
References: <390112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390112#issuecomment-2726574258
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently there are no changes in this release: https://github.com/veraPDF/veraPDF-apps/compare/v1.26.4...v1.26.5

Currently verapdf fails to build due to a hash mismatch for the maven dependencies. After conducting a quick bisection, I found that the last update of verapdf ([1.26.2 -> 1.26.4](https://github.com/NixOS/nixpkgs/pull/370610)) appears to be the source of the issue. This is peculiar, as the hash worked perfectly fine when it was initially updated.
