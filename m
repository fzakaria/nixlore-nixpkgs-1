From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: add support for logo in catppuccin (two-step) theme
Date: Sun, 14 Apr 2024 17:29:40 +0000
Message-ID: <304045.c2054128449@nixpkgs.nixlore.dev>
In-Reply-To: <304045@nixpkgs.nixlore.dev>
References: <304045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304045#issuecomment-2054128449
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think a plymouth theme should be part of the plymouth module, but rather be in its own package.

This doesn't add the theme.

This module has an option for a logo to add.
Currently only the builtin bgrt, spinfinity and any themes that are compiled with `PLYMOUTH_LOGO_FILE` are supported.

My addition makes it so when a user chooses to use the catpuccin theme, the logo option acts as expected. And also sets a precedent going forward that we can support the logo option with other edge case plymouth themes
