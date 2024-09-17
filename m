From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Tue, 17 Sep 2024 07:55:04 +0000
Message-ID: <298944.c2354804088@nixpkgs.nixlore.dev>
In-Reply-To: <298944@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#issuecomment-2354804088
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the test times out locally too (x86)

Hm...I wonder what the issue is here. It just ran successfully for me on two different x86_64-linux nixos machines; one of them not managed by to check whether it's some obscure setting or so ;) It also succeeded on on aarch64-linux in ofborg. Going to ask ofborg to run again to see whether it's flaky?

EDIT: It's either flaky or i misunderstand how the checks are run in CI; can re-produce after a rebase.

@teto At this point I am guessing, but could you check whether adding `--disable-gpu` to chromiums flags in the test changes something for you?

Just wanted to use firefox with playwright half a year ago, wrote a test and now I am trying to get the test to pass with chromium :sweat_smile:
