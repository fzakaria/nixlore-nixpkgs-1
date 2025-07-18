From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitcoin and bitcoin-knots (gpg) verification
Date: Fri, 18 Jul 2025 15:07:29 +0000
Message-ID: <425555.c3089798919@nixpkgs.nixlore.dev>
In-Reply-To: <425555@nixpkgs.nixlore.dev>
References: <425555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425555#issuecomment-3089798919
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any particular reason why `guix-sigs` gets its own derivation instead of being treated as a fixed-output derivation like `checksums` and `signatures`?
