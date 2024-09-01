From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winbox4: init at 4.0beta9
Date: Sun, 01 Sep 2024 19:33:15 +0000
Message-ID: <338351.c2323470816@nixpkgs.nixlore.dev>
In-Reply-To: <338351@nixpkgs.nixlore.dev>
References: <338351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338351#issuecomment-2323470816
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it be a good idea to avoid adding the version number in the name of the package ? (e.g., `pkgs/by-name/wi/winbox4/package.nix` => `pkgs/by-name/wi/winbox/package.nix`)
> 
> I would be in favour to package `winbox4` the same way `winbox3` is packaged (not in `pkgs/by-name`), then, when `winbox4` is out of beta, move it to `pkgs/by-name`.

My assumption was this:

1. WinBox 4 becomes stable
2. We make `winbox4` the default `winbox`
3. Some time later (or right away), we drop `winbox3`
4. We rename `winbox4` to `winbox` and create an alias for `winbox4` (?)
