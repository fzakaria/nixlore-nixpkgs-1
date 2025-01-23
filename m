From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Thu, 23 Jan 2025 19:14:39 +0000
Message-ID: <370750.c2610815520@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2610815520
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say it's fast-fix time!

@jmbaur has a patch for systemd he's testing right now (one of their Meson build files was missing a conditional guard) and I'm free to fix things right now.

@philiptaron in the interest of unbreaking stuff, would it be reasonable to create PRs with fixes or disable the hook and issues for followup so the additions don't get lost (because we consider breakage under the hook to be caused by bugs)?
