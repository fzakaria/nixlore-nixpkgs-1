From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.libunwind
Date: Sun, 16 Jun 2024 08:41:32 +0000
Message-ID: <313287.c2171264202@nixpkgs.nixlore.dev>
In-Reply-To: <313287@nixpkgs.nixlore.dev>
References: <313287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313287#issuecomment-2171264202
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like libunwind addressed this on main Jun 11th:

https://github.com/libunwind/libunwind/commit/55448f6a41064dcf34cc6be2947b0882ed744639

And there is a backport PR to the 1.8 series: https://github.com/libunwind/libunwind/pull/770
