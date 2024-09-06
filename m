From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: fix cross-compiling to armv7
Date: Fri, 06 Sep 2024 02:49:18 +0000
Message-ID: <339822.c2333082667@nixpkgs.nixlore.dev>
In-Reply-To: <339822@nixpkgs.nixlore.dev>
References: <339822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339822#issuecomment-2333082667
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Frontear Yep that was totally it, a similar diff where we append the cross-compilation cmake flags at the very beginning of `preConfigure` (prior to the manual cmake calls) also works. @Atemu I updated the commit to contain this information.
