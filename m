From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simple64: init at 2024.09.1; simple64-netplay-server: init at 2024.06.1
Date: Wed, 03 Apr 2024 17:36:45 +0000
Message-ID: <301287.c2035198024@nixpkgs.nixlore.dev>
In-Reply-To: <301287@nixpkgs.nixlore.dev>
References: <301287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301287#issuecomment-2035198024
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building great. I am seeing some issues, though.

Going to netplay --> Join server results in a 'bad authentication code' error when changing server locations:

![image](https://github.com/NixOS/nixpkgs/assets/37268985/294d78ec-1ef7-409c-9a09-4eecaacb313c)

Upon trying to open a ROM:

```
Core: Using full mem base
Core: Goodname: Super Mario 64 (U) [!]
Core: Name: SUPER MARIO 64      
Core: MD5: 20B854B239203BAF6C961B850A4A51A2
Core: CRC: 635A2BFF 8B022326
Core: Imagetype: .z64 (native)
Core: Rom size: 8388608 bytes (or 8 Mb or 64 Megabits)
Core: Version: 1444
Core: Manufacturer: Nintendo
Core: Country: USA
Core: input plugin did not specify a render callback; there will be no on screen display by the input plugin.
Core: Using NTSC PIF ROM
Core: Using video capture backend: dummy
Core: Game controller 0 (Standard controller) has a Memory pak plugged in
Core: Game controller 1 (Standard controller) has a Memory pak plugged in
Core: Game controller 2 (Standard controller) has a Memory pak plugged in
Core: Game controller 3 (Standard controller) has a Memory pak plugged in
Core: Using CIC type X102
Video Error: Could not start GFX plugin
Core Status: Rom closed.
```

The Flatpak version of simple64 doesn't return these errors. Unsure if it's because I'm running it from the `nixpkgs-review` shell.
