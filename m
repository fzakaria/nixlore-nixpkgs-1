From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: enable-libstdcxx-time in stdcxx
Date: Thu, 18 Jan 2024 08:04:15 +0000
Message-ID: <275716.c1897983455@nixpkgs.nixlore.dev>
In-Reply-To: <275716@nixpkgs.nixlore.dev>
References: <275716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275716#issuecomment-1897983455
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm testing this.

It's unclear to me why upstream (gcc) hasn't made `--enable-libstdcxx-time=yes` the default.  @trofi do you know?  Is there some disadvantage to `=yes`?

I found a [bugzilla issue](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=52680) with a lot of discussion about making `=yes` the default but couldn't find any arguments against it.

Note that `--enable-libstdcxx-time=rt` would change the default linkage of binaries, so we shouldn't do that.
