From: "hackrdotsh" <hackrdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: code-cursor: missing entries to install `cursor` and `code` commands on NixOS
Date: Sun, 27 Apr 2025 21:44:17 +0000
Message-ID: <402342.c2833653796@nixpkgs.nixlore.dev>
In-Reply-To: <402342@nixpkgs.nixlore.dev>
References: <402342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402342#issuecomment-2833653796
X-GitHub-Login: hackrdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It sounds like the best option for your case is to download the Cursor dmg directly and not install it via nix.

on macOS I'm using the Cursor DMG directly. That's not the issue.

I think that (and I'm okay if you don't see it as a priority) on NixOS there should at least be an option along the lines of `programs.cursor.enableCodeAlias = true;` or `programs.cursor.enableCursorAlias = true;` which would add a bash script to the path under your home-manager bin folder or the system's bin folder that simply takes place of `cursor` and/or `code` and mimics the functionality we observe in macOS and presumably other linux distros (and windows too).
