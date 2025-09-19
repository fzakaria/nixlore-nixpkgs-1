From: "Squalmals" <Squalmals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdk24: openjdk-24.0.1+9 build failure on java.lang.IllegalArgumentException duplicate element jdk.jsobject
Date: Fri, 19 Sep 2025 20:35:12 +0000
Message-ID: <412283.c3313736844@nixpkgs.nixlore.dev>
In-Reply-To: <412283@nixpkgs.nixlore.dev>
References: <412283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412283#issuecomment-3313736844
X-GitHub-Login: Squalmals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this a problem since r-ryantm updated the package or did I miss something in testing when I innited it at 24+36? Could you try maybe at [#397129](https://github.com/NixOS/nixpkgs/pull/397129) ?

I can reproduce with nixpkgs pinned to [#397129](https://github.com/NixOS/nixpkgs/pull/397129). The error message still references the same duplicate element.
