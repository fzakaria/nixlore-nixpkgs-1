From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: cross compile
Date: Fri, 04 Apr 2025 13:08:41 +0000
Message-ID: <395996.c2778691350@nixpkgs.nixlore.dev>
In-Reply-To: <395996@nixpkgs.nixlore.dev>
References: <395996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395996#issuecomment-2778691350
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `autoreconfHook` not work here?

that sounds neater but gives me:

```
       > autoheader: warning: missing template: JEMALLOC_UAF_DETECTION
       > autoheader: warning: Use AC_DEFINE([JEMALLOC_UAF_DETECTION], [], [Description])
```
