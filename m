From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OrganicMaps shows only black screen
Date: Mon, 09 Dec 2024 13:57:32 +0000
Message-ID: <331344.c2528031091@nixpkgs.nixlore.dev>
In-Reply-To: <331344@nixpkgs.nixlore.dev>
References: <331344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331344#issuecomment-2528031091
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears the bug has been finally fixed upstream: https://github.com/organicmaps/organicmaps/pull/9814.
I think we should add a [patch](https://patch-diff.githubusercontent.com/raw/organicmaps/organicmaps/pull/9814.patch) for 24.11, the fix seems simple enough.
