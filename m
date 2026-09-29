From: "adam-tj" <adam-tj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-mpv-shim: SVP intergration failed
Date: Tue, 29 Sep 2026 13:30:16 +0000
Message-ID: <393159.c5891308859@nixpkgs.nixlore.dev>
In-Reply-To: <393159@nixpkgs.nixlore.dev>
References: <393159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393159#issuecomment-5891308859
X-GitHub-Login: adam-tj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gotten this to work with nixpkgs and I edited the [package.nix](https://github.com/adam-tj/nixpkgs/blob/master/pkgs/by-name/je/jellyfin-mpv-shim/package.nix). The app has been redesigned mostly from scratch and comes with its own built in gui and mpv player. Given there's a GUI option in the app to enable SVP which requires vapoursynth to function I believe that support for this should be enabled in this specific application.

Can I make a PR? @jojosch @xddxdd
