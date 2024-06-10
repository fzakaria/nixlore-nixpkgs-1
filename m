From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2024-06-04 -> 0-unstable-2024-06-08
Date: Mon, 10 Jun 2024 18:41:20 +0000
Message-ID: <318747.c2159053088@nixpkgs.nixlore.dev>
In-Reply-To: <318747@nixpkgs.nixlore.dev>
References: <318747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318747#issuecomment-2159053088
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason the fonts patch isn't needed anymore?

With the version you have here  I get the following error when loading a page:
```
VERIFICATION FAILED: m_default_font at /build/source/Ladybird/FontPlugin.cpp:45
/nix/store/wlpj1d187hh4yfdpbf1nbgkk4b478jih-ladybird-0-unstable-2024-06-08/libexec/../lib/liblagom-ak.so.0(ak_verification_failed+0xbd) [0x7f94eab26ebd]
/nix/store/wlpj1d187hh4yfdpbf1nbgkk4b478jih-ladybird-0-unstable-2024-06-08/libexec/WebContent() [0x500eb8]
/nix/store/wlpj1d187hh4yfdpbf1nbgkk4b478jih-ladybird-0-unstable-2024-06-08/libexec/WebContent() [0x43894c]
/nix/store/wlpj1d187hh4yfdpbf1nbgkk4b478jih-ladybird-0-unstable-2024-06-08/libexec/WebContent(main+0xf2) [0x42b202]
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libc.so.6(+0x2a10e) [0x7f94e7a3d10e]
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libc.so.6(__libc_start_main+0x89) [0x7f94e7a3d1c9]
/nix/store/wlpj1d187hh4yfdpbf1nbgkk4b478jih-ladybird-0-unstable-2024-06-08/libexec/WebContent() [0x42b335]
58894.632 Ladybird(637679): WebContent process crashed!
58894.632 Ladybird(637679): WebContent has crashed 5 times in quick succession! Not restarting...
```

My guess is it still needs the fonts patch?
