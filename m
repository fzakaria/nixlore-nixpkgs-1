From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Sun, 23 Mar 2025 16:31:56 +0000
Message-ID: <377785.c2746301044@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#issuecomment-2746301044
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `torch` build is still failing, because not all XNNPACK changes have been done correctly. Maybe solution is to just use gcc13Stdenv for aarch64-linux for now?

Also there is a patch that does not apply for `torchaudio` causing another build failure.
