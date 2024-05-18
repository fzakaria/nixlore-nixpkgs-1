From: "GameDungeon" <GameDungeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Sat, 18 May 2024 01:37:23 +0000
Message-ID: <285941.c2118553509@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2118553509
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First thanks for the great work on this. I was using this to use godot just fine until recently. I updated (and changed other things on my system) and now godot crashes on startup. Could you verify that if this still works after updating to the latest version so I can try and figure out of this is a nix problem or an issue with my system?

```
free(): invalid pointer
Aborted (core dumped)
```
