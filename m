From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkiwix: 13.1.0 -> 14.0.0
Date: Fri, 18 Oct 2024 04:45:27 +0000
Message-ID: <348432.c2421356658@nixpkgs.nixlore.dev>
In-Reply-To: <348432@nixpkgs.nixlore.dev>
References: <348432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348432#issuecomment-2421356658
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

neither `kiwix` nor `kiwix-tools` compile against 14.0.0. IUUC, the tip version of each _should_ though, so we can update to unstable versions if desired.

this is the same thing which happened with the last libkiwix release though. i'm inclined to just wait until kiwix and kiwix-tools make their next release, unless somebody really wants the new `libkiwix` sooner.

tracking issues for upstream releases:
- <https://github.com/kiwix/kiwix-desktop/issues/1000>
- <https://github.com/kiwix/kiwix-tools/issues/696>
