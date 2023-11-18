From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmospwd: Fix static compilation
Date: Sat, 18 Nov 2023 23:36:16 +0000
Message-ID: <268220.c1817677918@nixpkgs.nixlore.dev>
In-Reply-To: <268220@nixpkgs.nixlore.dev>
References: <268220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268220#issuecomment-1817677918
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly enough it compiles just fine on x86 if you comment out `sys/io.h` include, but it uses `__asm__` anyway, so it will work only on x86
