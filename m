From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 4
Date: Mon, 16 Sep 2024 19:00:13 +0000
Message-ID: <335631.c2353690722@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631#issuecomment-2353690722
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like those are wrong:


```
-escapeStr
-escapeSystemdPath
-escapeUnitName
-filterConfig
-filterForward
```

was already fixed.
