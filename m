From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Wed, 27 Aug 2025 16:53:06 +0000
Message-ID: <413255.c3228988934@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-3228988934
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there any reference configuration for running steam with fex-emu on nixos

I would call it more of a proof-of-concept than a proper "reference", but this is what I use to game on my ARM laptop: https://codeberg.org/kuruczgy/aarch64-gaming/ I have not verified whether the library forwarding works correctly with my setup with this PR.

(Instead of a RootFS it uses the `buildFHSEnv` of steam. Because of this it also involves a bunch of aarch64 -> x86_64 cross compilation, which breaks constantly on nixpkgs updates.)

Also see @valpackett's Flatpak thingy from above in this thread: https://codeberg.org/valpackett/fexwrap
