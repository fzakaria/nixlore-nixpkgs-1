From: "gjelsas" <gjelsas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to start yubioath-flutter
Date: Mon, 27 May 2024 21:55:08 +0000
Message-ID: <313292.c2134082578@nixpkgs.nixlore.dev>
In-Reply-To: <313292@nixpkgs.nixlore.dev>
References: <313292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313292#issuecomment-2134082578
X-GitHub-Login: gjelsas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having similar terminal outputs when running my prior working Python program that is written with [flet](https://github.com/flet-dev/flet) (the nix-package is python311Packages.flet). I opened an [issue](https://github.com/flet-dev/flet/discussions/3334) on the flet github page, but it seems its more a Nixos problem than a flet / flutter problem. I am not working with overlays at the moment, but developing inside a nix-shell environment. Normally flet would pull flutter too... Any hint how to mitigate this problem would be very much appreciated!
