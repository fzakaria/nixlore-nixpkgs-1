From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty-graphics: init at 0.15.1
Date: Fri, 16 May 2025 15:36:54 +0000
Message-ID: <407258.c2887071923@nixpkgs.nixlore.dev>
In-Reply-To: <407258@nixpkgs.nixlore.dev>
References: <407258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407258#issuecomment-2887071923
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking the lead on this, @VuiMuich, very much appreciated.

First of all building and running alacritty with `withGraphics = true` on `aarch64-darwin` works 🎉

What I'd find helpful, if you could provide a minimal working example (MWE), i.e.:
- [ ] a test image
- [ ] a command-line to display the test image in alacritty, e.g. `timg <https://timg.sh/> example.png`
- [ ] possibly a minimal alacritty config or command-line how you run alacritty, e.g.: `nix run github:nixos/nixpkgs/pull/407258/merge#alacritty-graphics -- --config-file /dev/null`
- [ ] and a screenshot that shows how the test image appears in alacritty for you

One thing that I noticed, that I haven't noticed (as of yet) with my regular setup are many occurrences of the following log message:

`[alacritty_terminal/src/term/mod.rs:2371:13] "[unhandled dcs_unhook]" = "[unhandled dcs_unhook]`

I'm not sure (yet) whether this is specific to my setup or this PR's alacritty build.
