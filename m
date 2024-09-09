From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: drop gnome2.GConf dependency
Date: Mon, 09 Sep 2024 02:10:17 +0000
Message-ID: <340633.c2336975834@nixpkgs.nixlore.dev>
In-Reply-To: <340633@nixpkgs.nixlore.dev>
References: <340633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340633#issuecomment-2336975834
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you confident that it's no longer needed by any games or by steam?

Not really, it could cause breakage.

About to test after booting into the gcc-14 branch. There is still some things I have to fix or build before that.

> manually override the compiler version for ORBit to gcc_13

afaik that can also cause breakage and why it wasn't a course of action I considered. UnU
