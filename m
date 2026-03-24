From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_megacmd_1.7.0_=E2=86=92_2.0.0?=
Date: Tue, 24 Mar 2026 17:00:10 +0000
Message-ID: <380258.c4119871009@nixpkgs.nixlore.dev>
In-Reply-To: <380258@nixpkgs.nixlore.dev>
References: <380258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380258#issuecomment-4119871009
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just started trying this package update like 2 hours ago, and I also hit with the problem of pkg-config failing to find cryptopp. It is very strange. There are plenty of packages that use cryptopp and pkg-config (such as MEGAsync), but they do not seem to have a problem with it. There is also `lib/pkgconfig/libcryptopp.pc` in `cryptopp.dev`.
