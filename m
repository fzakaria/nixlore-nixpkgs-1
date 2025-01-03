From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: unpin apple-sdk_11
Date: Fri, 03 Jan 2025 16:26:32 +0000
Message-ID: <370445.c2569497445@nixpkgs.nixlore.dev>
In-Reply-To: <370445@nixpkgs.nixlore.dev>
References: <370445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370445#issuecomment-2569497445
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW the Facebook libraries (`folly`, `edencommon`, etc.) are only huge rebuilds on Linux, which this PR shouldn’t rebuild. So I think a lot of this can still go straight to `master` – presumably everything except the changes in [#370445 (comment)](https://github.com/NixOS/nixpkgs/pull/370445#issuecomment-2568753649).

Yeah, I didn't think they should rebuild either... just saw a lot of stuff getting flagged in my nixpkgs-review locally and was being cautious. Running it again looks like it was listing them as just affected but not actual needing rebuild. So I think we are good.
