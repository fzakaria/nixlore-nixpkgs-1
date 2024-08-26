From: "vgvassilev" <vgvassilev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: workaround upsteam issue 14778
Date: Mon, 26 Aug 2024 19:39:42 +0000
Message-ID: <292446.c2310943464@nixpkgs.nixlore.dev>
In-Reply-To: <292446@nixpkgs.nixlore.dev>
References: <292446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292446#issuecomment-2310943464
X-GitHub-Login: vgvassilev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still can't understand why the symbols clash. libCling does not (should not) re-export symbols. How did you conclude that the symbols are re-exported? Is the system dynamic linker (dyld) ignoring RTLD_LOCAL?

Ah, wait. Can you also do ldd on the rest of the root libraries. Just to make sure that somehow libLLVM.so was not somehow added as needed to any of them...
