From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcodes-contrib-drivers: Disable Darwin-specific broken test
Date: Sun, 08 Sep 2024 23:37:22 +0000
Message-ID: <340573.c2336864499@nixpkgs.nixlore.dev>
In-Reply-To: <340573@nixpkgs.nixlore.dev>
References: <340573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340573#issuecomment-2336864499
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good to me, but I don't know how conventional is the use of `stdenvNoCC`. I get that a C compiler is not needed to check the host platform, but maybe it is not worth differing from the rest of the code base for this.

See the review comments by @drupol in #340224
