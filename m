From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: 2.20240825.2 -> 2.20241110.0
Date: Tue, 12 Nov 2024 06:56:36 +0000
Message-ID: <355279.c2469741435@nixpkgs.nixlore.dev>
In-Reply-To: <355279@nixpkgs.nixlore.dev>
References: <355279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355279#issuecomment-2469741435
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I honestly don't know, many `tzdata` usages in nixpkgs seem to also involve patching in zoneinfo paths.

According to the [bug report](https://github.com/iv-org/invidious/issues/5067) it should be obvious enough in the logs if it turns out to be necessary. Requires navigating to the subscriptions page.
