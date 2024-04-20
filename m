From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jimtcl
Date: Sat, 20 Apr 2024 17:23:54 +0000
Message-ID: <304802.c2067735309@nixpkgs.nixlore.dev>
In-Reply-To: <304802@nixpkgs.nixlore.dev>
References: <304802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304802#issuecomment-2067735309
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Checking for readline ...not found
Checking libs for readline...no
Extension readline...
Error: dependencies not met
Try: 'configure --help' for options
```

This might be related to #288624, where readline can't be consumed in `pkgsStatic`, too..
