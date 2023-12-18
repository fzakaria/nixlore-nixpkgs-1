From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wagtail: 5.1.3 -> 5.2.2
Date: Mon, 18 Dec 2023 20:03:30 +0000
Message-ID: <273359.c1861501286@nixpkgs.nixlore.dev>
In-Reply-To: <273359@nixpkgs.nixlore.dev>
References: <273359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273359#issuecomment-1861501286
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64-darwin error might be a regression however, since it [passes on hydra](https://hydra.nixos.org/build/244072688). @wegank, is opencv float precision issues common on darwin?
