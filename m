From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: enable-libstdcxx-time in stdcxx
Date: Thu, 18 Jan 2024 10:51:03 +0000
Message-ID: <275716.c1898243351@nixpkgs.nixlore.dev>
In-Reply-To: <275716@nixpkgs.nixlore.dev>
References: <275716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275716#issuecomment-1898243351
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having built `stdenv.cc.cc` with and without `--enable-libstdcxx-time` I did not find any material difference in headers or library imports or code on `x86_64-linux`. The change still looks like a no-op to me.
