From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go_1_23 is not exported for non-Darwin systems
Date: Mon, 23 Sep 2024 09:51:32 +0000
Message-ID: <343923.c2367730768@nixpkgs.nixlore.dev>
In-Reply-To: <343923@nixpkgs.nixlore.dev>
References: <343923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343923#issuecomment-2367730768
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix search nixpkgs go_1_23
* legacyPackages.x86_64-linux.go_1_23 (1.23.1)
  Go Programming language
```

all-packages still works same way, nothing changed there, maybe something else is at hand, what platform/system are you ? and maybe `nix-info -m`
