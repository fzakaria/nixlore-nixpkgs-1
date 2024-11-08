From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5-configtool propagates some packages
Date: Fri, 08 Nov 2024 20:54:15 +0000
Message-ID: <354026.c2465733786@nixpkgs.nixlore.dev>
In-Reply-To: <354026@nixpkgs.nixlore.dev>
References: <354026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354026#issuecomment-2465733786
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has nothing to do with `kdePackages.callPackage`, and everything to do with the `extra-cmake-modules` hook. This is intentional, it will propagate everything that exposes a dbus service because the application may want to activate it.
