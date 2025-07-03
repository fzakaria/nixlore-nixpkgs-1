From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: oolite
Date: Thu, 03 Jul 2025 12:52:51 +0000
Message-ID: <386581.c3032159567@nixpkgs.nixlore.dev>
In-Reply-To: <386581@nixpkgs.nixlore.dev>
References: <386581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386581#issuecomment-3032159567
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linker error is now gone, but the compiled binary crashes with:
```
oolite: src/Core/Entities/ShipEntity.m:14876: -[ShipEntity(SubEntityRelationship) isShipWithSubEntityShip:]: Assertion `[self isShip]' failed.
Aborted (core dumped)
```

If somebody wants to help with the debugging: https://github.com/Kupac/nixpkgs/tree/package_oolite
