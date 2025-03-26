From: "SapuSeven" <SapuSeven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCAD OpenGL doesn't work anymore
Date: Wed, 26 Mar 2025 21:51:16 +0000
Message-ID: <338062.c2755824728@nixpkgs.nixlore.dev>
In-Reply-To: <338062@nixpkgs.nixlore.dev>
References: <338062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338062#issuecomment-2755824728
X-GitHub-Login: SapuSeven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried `kicad-unstable` from nixpkgs unstable, accelerated graphics are working again!

Though I had to use an overlay to get it to build (see [#335003](https://github.com/NixOS/nixpkgs/issues/335003#issuecomment-2755803376)):
```
kicad = (prev.kicad.override {
  stable = true;
});
```
