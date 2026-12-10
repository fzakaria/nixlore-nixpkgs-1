From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] telegram-desktop: 7.4.4 -> 7.5.3
Date: Thu, 10 Dec 2026 00:18:04 +0000
Message-ID: <595331.c7570324892@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331#issuecomment-7570324892
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210001804.Ezx4c0xNBAzaacEs3vNckenDB2PJ2KJknsQ2bf2QmWo@z>

> > Likely, but for packaged application is the hash verification still useful? It is disabled on linux, so I've added a patch also disabling that on darwin: [43dc236](https://github.com/NixOS/nixpkgs/pull/595331/commits/43dc236683000957d9e0834915aaefe4ed2adc98)
> 
> I have a feel disabling the pin upstream will be troublesome. So I will be very thankful if you test the patch so that it could be upstreamed that way at least (if you need an upstream fix).

Yeah I could try, but per https://github.com/tdlib/telegram-bot-api/issues/947 I can't even send myself a widget? Are there a demo bot?
