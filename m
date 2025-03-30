From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Sun, 30 Mar 2025 17:34:27 +0000
Message-ID: <394610.c2764667009@nixpkgs.nixlore.dev>
In-Reply-To: <394610@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#issuecomment-2764667009
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably much of the manual string parsing could be avoided by using the [`libpkgconf` API](https://github.com/pkgconf/pkgconf/blob/1d37e711cefe83e6b5393b424af4c94da4e7e9d3/libpkgconf/libpkgconf.h).
