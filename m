From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Tue, 26 Nov 2024 13:22:14 +0000
Message-ID: <354535.c2500791222@nixpkgs.nixlore.dev>
In-Reply-To: <354535@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#issuecomment-2500791222
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not 100% that `hwclock` command is even needed anymore. The [commit that added it](https://github.com/NixOS/nixpkgs/commit/f73ff0529ef079cb9b53b25201766d670287b28f) is over 10 years old and doesn't provide an explanation for why it's there other than a bug in an ancient version of qemu.

+1 for just removing those hacks.
