From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 8.4.0 -> 8.5.0
Date: Sat, 06 Jan 2024 21:56:21 +0000
Message-ID: <272886.c1879840296@nixpkgs.nixlore.dev>
In-Reply-To: <272886@nixpkgs.nixlore.dev>
References: <272886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272886#issuecomment-1879840296
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on aarch64-{darwin,linux}, x86_64-{darwin,linux} and also cross to aarch64-multiplatform.

Passthrough test work, except for `withCheck`, which regresses either on test `1474` or `1477`, sometimes both.

1474 removed on curl master https://github.com/curl/curl/commit/de0cd5e8e7c9a0cbf28c4a9dec998ad4b6dfa08c due to flakyness.
