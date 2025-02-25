From: "YvanDaSilva" <YvanDaSilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bento: 1.5.0 -> 1.5.1
Date: Tue, 25 Feb 2025 14:14:21 +0000
Message-ID: <385007.c2682114510@nixpkgs.nixlore.dev>
In-Reply-To: <385007@nixpkgs.nixlore.dev>
References: <385007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385007#issuecomment-2682114510
X-GitHub-Login: YvanDaSilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@genga898 ok, done updated the nix file.
Had to add proxyVendor as it was generating two different hashes for different platforms.
This is why CI was failing.

see: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.section.md#proxyvendor-var-go-proxyvendor

I tested on darwin, it builds fine still.
