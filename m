From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Tue, 02 Apr 2024 14:29:17 +0000
Message-ID: <297434.c2032198351@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2032198351
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is not an issue on ly, but nixos modules. Wayland sessions and xsessions (desktop files) are generated in services.xserver.displayManager module (<nixpkgs>/services/x11/display-manager/default.nix defines options.services.xserver.displayManager.sessionData). Without xserver, no desktop files on wayland is generated currently.

Oh, that's too bad. I like having a package set as small as possible, so I'll keep an eye out for that to be possible with ly and wayland. I'm pretty happy with tuigreet at the moment, so I'll keep using that for now.

Regarding the PR: I still think you should add the xserver requirement somewhere, either in documentation or in the module itself (with a clear comment on why it's necessary).
