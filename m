From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper: spurious and repeated `--target` warnings when building packages with ghc on macOS
Date: Tue, 11 Mar 2025 21:50:33 +0000
Message-ID: <389038.c2715783744@nixpkgs.nixlore.dev>
In-Reply-To: <389038@nixpkgs.nixlore.dev>
References: <389038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389038#issuecomment-2715783744
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/379593, which just got into staging and will go out in a couple weeks.
