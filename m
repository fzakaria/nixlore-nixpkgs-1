From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Mon, 03 Feb 2025 21:04:33 +0000
Message-ID: <302688.c2632072376@nixpkgs.nixlore.dev>
In-Reply-To: <302688@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#issuecomment-2632072376
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a quick survey as to which Linux distros enabled OpenSSH with Kerberos support by default. Those are **Debian** (and by extension its many derivatives like Ubuntu), **Fedora** (i.e. also on RHEL, CentOS, AlmaLinux, RockyLinux, and other derivatives), **Arch Linux** (which includes the currently extremely popular CachyOS and EndeavourOS), **OpenSuSE**. Case in point though, it is disabled by default on Gentoo, because the global USE flag `kerberos` is not set by default.

While the statement "should not impact too many users" is probably true, it completely [breaks my workflow](https://xkcd.com/1172/) and I don't see myself mass-rebuilding packages all the time.
