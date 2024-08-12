From: "pacjo" <pacjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.dasbus: Namespace GLib not available when importing package during runtime
Date: Mon, 12 Aug 2024 12:37:08 +0000
Message-ID: <334089.c2283860834@nixpkgs.nixlore.dev>
In-Reply-To: <334089@nixpkgs.nixlore.dev>
References: <334089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334089#issuecomment-2283860834
X-GitHub-Login: pacjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh my... it works! `wrapGAppsHook4` fixed it. Thanks so much!

I pretty sure I tried it before with `wrapGAppsHook` and it didn't work. Do you know why could that be?

Also, is it something I can add to nixpkgs, or should it be used to tools like `poetry2nix` instead?
Alongside `lnxlink` I packaged `dbus-idle`, `dbus-mediaplayer`, `dbus-networkdevices`, `dbus-notification`, `nvsmi`, `pyalsaaudio` and `pyamdgpuinfo` to get it working. Those latter could make a nice addition to the repo in my opinion.
