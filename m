From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura-appimage: init at 5.9.0
Date: Sat, 28 Dec 2024 12:19:59 +0000
Message-ID: <367409.c2564311820@nixpkgs.nixlore.dev>
In-Reply-To: <367409@nixpkgs.nixlore.dev>
References: <367409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367409#issuecomment-2564311820
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package worked for me. Thank you, @nh2!. 👍️

> Attribute `pkgs.cura-appimage` is a new top-level package using `pkgs.callPackage ./pkgs/applications/misc/cura/appimage.nix { /* ... */ }`.
>  Please define it in pkgs/by-name/cu/cura-appimage/package.nix instead.

But it needs to be moved...
