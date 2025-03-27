From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper: spurious and repeated `--target` warnings when building packages with ghc on macOS
Date: Thu, 27 Mar 2025 14:29:45 +0000
Message-ID: <389038.c2758271377@nixpkgs.nixlore.dev>
In-Reply-To: <389038@nixpkgs.nixlore.dev>
References: <389038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389038#issuecomment-2758271377
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about rather than trying to sniff the target values we just introduce an environment variable e.g. `NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING`?
