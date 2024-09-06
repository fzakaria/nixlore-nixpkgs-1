From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: post-stc-ng test fixes
Date: Fri, 06 Sep 2024 10:47:39 +0000
Message-ID: <340046.c2333788377@nixpkgs.nixlore.dev>
In-Reply-To: <340046@nixpkgs.nixlore.dev>
References: <340046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340046#issuecomment-2333788377
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably report this bug but I guess it seems hard to find a minimal reproducer (maybe `--store` + channels + filesets is just totally broken in general?).
