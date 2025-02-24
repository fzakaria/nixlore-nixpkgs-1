From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: crash when displaying Unicode characters
Date: Mon, 24 Feb 2025 15:29:07 +0000
Message-ID: <384729.c2678811413@nixpkgs.nixlore.dev>
In-Reply-To: <384729@nixpkgs.nixlore.dev>
References: <384729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384729#issuecomment-2678811413
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it help if we would add those fonts to the fontconfig used here https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/we/wezterm/package.nix#L68 ?

Even if this worked not sure if it would make sense to bloat the default closure of the package for fonts that the user may not even want to use.

We need to fix the actual issue, the fallback to system fonts should work.
