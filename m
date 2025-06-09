From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 2.0.9 -> 2.0.12
Date: Mon, 09 Jun 2025 18:31:59 +0000
Message-ID: <409742.c2956608177@nixpkgs.nixlore.dev>
In-Reply-To: <409742@nixpkgs.nixlore.dev>
References: <409742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409742#issuecomment-2956608177
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found a problem regarding the failing test that may be resolved by running `meson compile ux-capsule-tar` before the tests. I've also tried to fix the issue in fwupd. See: https://github.com/fwupd/firmware-hp/issues/4#issuecomment-2956603714
