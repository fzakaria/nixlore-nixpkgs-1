From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-gamble: 2.9.0 -> 2.10.0
Date: Mon, 24 Mar 2025 15:14:52 +0000
Message-ID: <391370.c2748488592@nixpkgs.nixlore.dev>
In-Reply-To: <391370@nixpkgs.nixlore.dev>
References: <391370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391370#issuecomment-2748488592
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@khaneliman This test used to be flaky and was disabled since a long time https://gitlab.com/pinage404/git-gamble/-/commit/78144b71e7f9007574fe2f06b51d5785a6980177

After recent changes, i didn't see it failing again and seems stabilized

I re-enabled this test https://gitlab.com/pinage404/git-gamble/-/commit/9c3f28300268754595b3560b91899898b06b7ba0

I don't know how to have a permanent robust fix, i need help

Should i disable this test ?
