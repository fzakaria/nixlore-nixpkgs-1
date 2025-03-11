From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrc: init at 2.1
Date: Tue, 11 Mar 2025 18:59:49 +0000
Message-ID: <356111.c2715417854@nixpkgs.nixlore.dev>
In-Reply-To: <356111@nixpkgs.nixlore.dev>
References: <356111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356111#issuecomment-2715417854
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failed according to ofborg. Would suggest to fix, mark as broken, or limit meta.platforms

       > src/dispatch.cpp:55:69: error: use of undeclared identifier 'SIGPOLL'
       >         { "sigwinch", SIGWINCH }, { "sigio"    , SIGPOLL   }, { "sigpoll", SIGPOLL },
       >                                                                            ^
       > src/dispatch.cpp:970:8: warning: '<=>' is a single token in C++20; add a space to avoid a change in behavior [-Wc++20-compat]
       >         STROP(<=>,)
       >               ^
       >
       > 4 warnings and 2 errors generated.
       > make: *** [Makefile:10: bin/zrc] Error 1
