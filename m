From: "ElrohirGT" <ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arduino-ide: program not starting
Date: Sat, 18 Jul 2026 15:16:36 +0000
Message-ID: <421018.c5011777124@nixpkgs.nixlore.dev>
In-Reply-To: <421018@nixpkgs.nixlore.dev>
References: <421018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421018#issuecomment-5011777124
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems this is the error that stops the IDE from loading correctly... no clue why it happens just sometimes and others not tho:
```
2026-07-18T15:06:11.651Z root ERROR TypeError: Cannot read properties of null (reading 'getKeyMap')
```
