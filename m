From: "vgvassilev" <vgvassilev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: workaround upsteam issue 14778
Date: Mon, 26 Aug 2024 19:19:08 +0000
Message-ID: <292446.c2310904552@nixpkgs.nixlore.dev>
In-Reply-To: <292446@nixpkgs.nixlore.dev>
References: <292446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292446#issuecomment-2310904552
X-GitHub-Login: vgvassilev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm... are we hitting some version of https://bugs.freedesktop.org/show_bug.cgi?id=93103 ? We've had some weird experience with Messa: https://github.com/Axel-Naumann/llvm-mesa-reproducer/tree/master

Can you paste the output of `ldd /run/opengl-driver/lib/libGLX_mesa.so.0`?
