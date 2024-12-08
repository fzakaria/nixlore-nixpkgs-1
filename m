From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dart.xdg_directories: init
Date: Sun, 08 Dec 2024 11:26:56 +0000
Message-ID: <363174.c2525666602@nixpkgs.nixlore.dev>
In-Reply-To: <363174@nixpkgs.nixlore.dev>
References: <363174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363174#issuecomment-2525666602
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove workarounds treewide when kazumi is merged:

```
=> grep -rl 'buildFlutterApplication' . | xargs grep -rl 'xdg-user-dirs'
./by-name/en/ente-auth/package.nix
./by-name/fi/finamp/package.nix
./by-name/ma/mangayomi/package.nix
./by-name/on/oneanime/package.nix
```
