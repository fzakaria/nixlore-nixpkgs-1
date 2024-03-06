From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvapich: 2.3.7 -> 3.0
Date: Wed, 06 Mar 2024 08:29:18 +0000
Message-ID: <293499.c1980327612@nixpkgs.nixlore.dev>
In-Reply-To: <293499@nixpkgs.nixlore.dev>
References: <293499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293499#issuecomment-1980327612
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * scalapack passes some tests and then hangs (e.g. `xslu`, which also seems to make problems on x86_64-darwin?)
> * DBCSR passes 15/19 tests and then times out

This is not great. Scalapack also hangs (but in less tests), when built with the OFI device. I'll take a look if this connected to any of the many config options.
