From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gn1924: drop
Date: Sun, 03 Nov 2024 09:49:49 +0000
Message-ID: <353310.r2411817016@nixpkgs.nixlore.dev>
In-Reply-To: <353310@nixpkgs.nixlore.dev>
References: <353310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353310#pullrequestreview-2411817016
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Main difference with the [patch for default](https://gn.googlesource.com/gn/+/b5ff50936a726ff3c8d4dfe2a0ae120e6ce1350d) are fewer OS_* macros.

However, we could also drop this variant of gn entirely. It was introduced in https://github.com/NixOS/nixpkgs/pull/138359 to build envoy which has recently moved to the default gn https://github.com/NixOS/nixpkgs/pull/349028. Now gn1924 does not have any reverse dependencies anymore.
