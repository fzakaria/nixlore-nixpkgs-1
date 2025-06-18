From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Wed, 18 Jun 2025 22:40:54 +0000
Message-ID: <398727.c2985924686@nixpkgs.nixlore.dev>
In-Reply-To: <398727@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#issuecomment-2985924686
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Randy, what testing if any do you need?

I’ve been running this with my system configs for a while, and I’m using this branch as the base for my Swift work. It should build and work pretty well on both platforms (though it’s been a while since I built x86_64-darwin).

Maybe test cross-compilation, static, or something that has had tricky libc++ dependencies in the past? While this is a big change, it ends up being pretty compatible overall.
