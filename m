From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xgcc
Date: Thu, 28 Mar 2024 20:47:02 +0000
Message-ID: <299240.c2026087171@nixpkgs.nixlore.dev>
In-Reply-To: <299240@nixpkgs.nixlore.dev>
References: <299240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299240#issuecomment-2026087171
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OOM errors obviously break reproduciblity.

i'm not sure if i agree.  there's lots of external factors that can cause a build to fail (hard drive corruption, running out of disk space, power outages, the user pressing ^C), i'm not sure that makes a build not reproducible (it's not like these are somehow causing a different output to be produced).

it is a somewhat unclear error message, and you could try opening an issue in [nix](https://github.com/NixOS/nix) about that, although i'm not sure if there's an easy way to detect OOM errors, short of parsing the kernel logs.
