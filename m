From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: hyprpanel
Date: Sun, 19 Jan 2025 17:24:03 +0000
Message-ID: <350324.c2600950930@nixpkgs.nixlore.dev>
In-Reply-To: <350324@nixpkgs.nixlore.dev>
References: <350324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350324#issuecomment-2600950930
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It is finally here! Well, almost. I need [#373562](https://github.com/NixOS/nixpkgs/pull/373562) before I can open a PR for hyprpanel, but you can try and use it already!
> 
> I think this PR should not override AGS since Aylur made there breaking changes. It'd be more comfortable to use smth like pkgs.ags-1 for legacy version, pkgs.ags-2 for latest and pkgs.astal. for astal modules (as Aylur flake currently provides)

Last paragraph: https://github.com/NixOS/nixpkgs/pull/373562#discussion_r1914975896 (that's upstream maintainer)
