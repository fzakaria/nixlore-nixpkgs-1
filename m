From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: flutter/dart: add android as `flutterTargetPlatform`
Date: Thu, 02 May 2024 22:39:27 +0000
Message-ID: <307983.c2091863886@nixpkgs.nixlore.dev>
In-Reply-To: <307983@nixpkgs.nixlore.dev>
References: <307983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307983#issuecomment-2091863886
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this works fine for me...
```
sudo nix-store -r /nix/store/hm72mn3rsxhk5l1318bif30adbbfwwia-ncurses-abi5-compat-6.4.drv --check
```

That error is beyond me.. Maybe ask in a forum/matrix/discord. 

Also maybe try to repair the nix store with a command
