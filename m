From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pkgs/top-level/config.nix: nixfmt, declare options
Date: Mon, 05 Aug 2024 16:30:33 +0000
Message-ID: <330753.c2269466340@nixpkgs.nixlore.dev>
In-Reply-To: <330753@nixpkgs.nixlore.dev>
References: <330753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330753#issuecomment-2269466340
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's reproducible by adding an insecure package to a nixos config. Maybe we should revert for now?

Yeah, unless the fix is super simple. FWIW, I have [an unfree package](https://github.com/philiptaron/flock.nix/blob/lex/programs.nix#L272-L274) in my flake and no issues.
