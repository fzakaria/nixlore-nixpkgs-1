From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.adwaita-icon-theme incomplete after upgrading to 23.11
Date: Thu, 28 Dec 2023 01:03:40 +0000
Message-ID: <277208.c1870725394@nixpkgs.nixlore.dev>
In-Reply-To: <277208@nixpkgs.nixlore.dev>
References: <277208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277208#issuecomment-1870725394
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not incomplete, there were intentional cleanups:

> - fullcolor: use scalables instead of large bitmaps, using the app icon toolchain. [#205](https://gitlab.gnome.org/GNOME/adwaita-icon-theme/-/issues/205)
> - fullcolor: low res only at 16x16, lean onto the scalables for everything else

Evolution switching to symbolic icons is unrelated and can be changed back in _Preferences_ → _Apperance_.
