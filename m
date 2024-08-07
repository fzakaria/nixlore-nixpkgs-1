From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Steam games using Steamworks fail to connect
Date: Wed, 07 Aug 2024 12:56:39 +0000
Message-ID: <332990.c2273410194@nixpkgs.nixlore.dev>
In-Reply-To: <332990@nixpkgs.nixlore.dev>
References: <332990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332990#issuecomment-2273410194
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ rg -i '\bport\b' steam-16900.log        
249272:2596.793:0130:0134:warn:seh:OutputDebugStringW L"[2024.03.23-07.34.26:378][807]LogNet: Created socket for bind address: 0.0.0.0 on port 7777\r\n"
249278:2596.793:0130:0134:warn:seh:dispatch_exception L"[2024.03.23-07.34.26:378][807]LogNet: Created socket for bind address: 0.0.0.0 on port 7777\r\n"
249404:2596.793:0130:0134:warn:seh:OutputDebugStringA "[2024.03.23-07.34.26:378][807]LogNet: Created socket for bind address: 0.0.0.0 on port 7777\r\n"
249408:2596.793:0130:0134:warn:seh:dispatch_exception "[2024.03.23-07.34.26:378][807]LogNet: Created socket for bind address: 0.0.0.0 on port 7777\r\n"
249806:2596.795:0130:0134:warn:seh:OutputDebugStringW L"[2024.03.23-07.34.26:380][807]LogNet: GameNetDriver IpNetDriver_2147480525 IpNetDriver listening on port 7777\r\n"
249812:2596.795:0130:0134:warn:seh:dispatch_exception L"[2024.03.23-07.34.26:380][807]LogNet: GameNetDriver IpNetDriver_2147480525 IpNetDriver listening on port 7777\r\n"
249938:2596.795:0130:0134:warn:seh:OutputDebugStringA "[2024.03.23-07.34.26:380][807]LogNet: GameNetDriver IpNetDriver_2147480525 IpNetDriver listening on port 7777\r\n"
249942:2596.795:0130:0134:warn:seh:dispatch_exception "[2024.03.23-07.34.26:380][807]LogNet: GameNetDriver IpNetDriver_2147480525 IpNetDriver listening on port 7777\r\n"
```

Seems like you need port 7777 opened up.
