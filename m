From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add stenv.cc.cc.lib to fix loading shared libraries: libstdc++.so.6
Date: Tue, 07 Nov 2023 11:57:09 +0000
Message-ID: <265275.c1798361353@nixpkgs.nixlore.dev>
In-Reply-To: <265275@nixpkgs.nixlore.dev>
References: <265275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265275#issuecomment-1798361353
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh i missed that.
That would mean most likely one commit that would be like
```
windmill: 0.188.1 -> 0.200.0; fix build
Add necessary dynamic library 
```

Youll have to forgive me if the versions are not correct, im on my phone.
