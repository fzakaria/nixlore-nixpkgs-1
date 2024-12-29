From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dekko: init at 0.4.1
Date: Sun, 29 Dec 2024 17:37:41 +0000
Message-ID: <369062.c2564793207@nixpkgs.nixlore.dev>
In-Reply-To: <369062@nixpkgs.nixlore.dev>
References: <369062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369062#issuecomment-2564793207
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

got a bit further i guess :) fails now with

```
dekko> In file included from /build/source/build/upstream/quick-flux/quickfluxplugin_autogen/FFZO2OMKRL/moc_qfappscriptdispatcherwrapper.cpp:10:
dekko> /build/source/build/upstream/quick-flux/quickfluxplugin_autogen/FFZO2OMKRL/../../../../../upstream/quick-flux/quickflux/src/priv/qfappscriptdispatcherwrapper.h:6:10: fatal error: qfdispatcher.h: No such file or directory
dekko>     6 | #include "qfdispatcher.h"
dekko>       |          ^~~~~~~~~~~~~~~~
dekko> compilation terminated.
```
