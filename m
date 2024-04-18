From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: 123.0.6312.122 -> 124.0.6367.60, fix M124+ build by using the vendored libwebp
Date: Thu, 18 Apr 2024 16:59:47 +0000
Message-ID: <304768.c2064565231@nixpkgs.nixlore.dev>
In-Reply-To: <304768@nixpkgs.nixlore.dev>
References: <304768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304768#issuecomment-2064565231
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be a known bug for M124: https://issues.chromium.org/issues/329678163

Will try to backport https://chromium-review.googlesource.com/c/chromium/src/+/5375669 (https://github.com/chromium/chromium/commit/c7f4c58f896a651eba80ad805ebdb49d19ebdbd4) manually.
