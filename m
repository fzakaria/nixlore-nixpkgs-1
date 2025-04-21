From: "Garklein" <Garklein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exwm: add option to specify Emacs package
Date: Mon, 21 Apr 2025 00:07:18 +0000
Message-ID: <399840.c2817400041@nixpkgs.nixlore.dev>
In-Reply-To: <399840@nixpkgs.nixlore.dev>
References: <399840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399840#issuecomment-2817400041
X-GitHub-Login: Garklein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This may be useful for nix newcomers to use the Emacs they want (say `emacs-gtk`) for EXWM: even without this PR, you can use overlay to change the default Emacs like this
> 
> ```nix
> nixpkgs.overlays = [ (final: prev: { emacs = prev.emacs-gtk; }) ];
> ```

Thanks for the tip. As someone new to NixOS, I couldn't get `emacs-gtk` working at all with the EXWM package, and ended up using `services.xserver.windowManager.session` directly to start `emacs-gtk`. But how simple it is if you know how to do it!
