From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taterclient-ddnet: fix x86 darwin
Date: Wed, 13 Nov 2024 15:15:39 +0000
Message-ID: <355552.c2473911682@nixpkgs.nixlore.dev>
In-Reply-To: <355552@nixpkgs.nixlore.dev>
References: <355552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355552#issuecomment-2473911682
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> worried about maintainability if something within the SDK decides to be a hiccup for some reason - but i am fine with it.

Min SDK version will be increased in next release so most derivations that have to declare it can pull it out at that point. Right now x86 is set to apple-sdk_10_13 (I believe) so this just bumps it to match the current aarch64 default.
