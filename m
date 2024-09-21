From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kabeljau: Disable on Darwin
Date: Sat, 21 Sep 2024 23:06:51 +0000
Message-ID: <343347.c2365350619@nixpkgs.nixlore.dev>
In-Reply-To: <343347@nixpkgs.nixlore.dev>
References: <343347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343347#issuecomment-2365350619
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same error you would see on Hydra:

```sh
+ inkscape -o ./build/usr/share/icons/hicolor/32x32/apps/kabeljau.png -C -w 32 -h 32 --export-png-color-mode=RGBA_8 icons/hicolor/32x32/kabeljau.svg

*** Terminating app due to uncaught exception 'NSInternalInconsistencyException',
reason: 'Critical error: required built-in appearance SystemAppearance not found'
*** First throw call stack:
```

I'm curious what setting you have that allows the builder access to the UI.
