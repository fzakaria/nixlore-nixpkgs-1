From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6ct custom palette not being applied in dolphin
Date: Sat, 23 Nov 2024 16:57:23 +0000
Message-ID: <355602.c2495539792@nixpkgs.nixlore.dev>
In-Reply-To: <355602@nixpkgs.nixlore.dev>
References: <355602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355602#issuecomment-2495539792
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed with https://github.com/prasanthrangan/hyprdots/pull/1999

added the ff. to `~/.config/dolphinrc`

```
[UiSettings]
ColorScheme=*
```
