From: "bpresles" <bpresles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] Backport Linux 6.13 module fixes, set `latest` back to 6.13
Date: Sun, 26 Jan 2025 22:38:29 +0000
Message-ID: <376651.c2614619009@nixpkgs.nixlore.dev>
In-Reply-To: <376651@nixpkgs.nixlore.dev>
References: <376651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376651#issuecomment-2614619009
X-GitHub-Login: bpresles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Thanks for your tip, but I get this error:

```
      error: attribute 'moduleMakeFlags' missing
       at /nix/store/lf615vs2xxnk2da2gdfa4marjw3csdzh-source/extra/applesmc-next.nix:24:15:
           23|
           24|   makeFlags = kernel.moduleMakeFlags ++ [
             |               ^
           25|     "-C"
```

As if the patch from #376078, which apparently add support for this attribute, is not yet available ?
