From: "xfzv" <xfzv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gwenview does not open AVIF or JXL anymore
Date: Thu, 22 Jan 2026 16:36:32 +0000
Message-ID: <351863.c3785386369@nixpkgs.nixlore.dev>
In-Reply-To: <351863@nixpkgs.nixlore.dev>
References: <351863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351863#issuecomment-3785386369
X-GitHub-Login: xfzv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `kimageformats` in nixpkgs is Qt6, but `qimgv` is Qt5. I guess that would explain why it stopped working in the past: it was when the Qt5 version was dropped.

I was about to mention this. I can't tell precisely when it stopped working because I'm not using this machine very often, but I know it was working fine on 25.05.

> Nope, that's incorrect. qimgv [supports Qt6 as of 1.0.0](https://github.com/easymodo/qimgv/releases/tag/v1.0.0). The description in nixpkgs is out of date.

`qimgv` can be built with Qt6 but the version from Nixpkgs still uses Qt5, at least for me.

https://github.com/NixOS/nixpkgs/blob/3ceaaa8bc963ced4d830e06ea2d0863b6490ff03/pkgs/by-name/qi/qimgv/package.nix#L38-L41
