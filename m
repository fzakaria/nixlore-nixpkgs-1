From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winbox4: init at 4.0beta9
Date: Sun, 01 Sep 2024 19:25:49 +0000
Message-ID: <338351.r2274474457@nixpkgs.nixlore.dev>
In-Reply-To: <338351@nixpkgs.nixlore.dev>
References: <338351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338351#pullrequestreview-2274474457
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be a good idea to avoid adding the version number in the name of the package ? (e.g., `pkgs/by-name/wi/winbox4/package.nix` => `pkgs/by-name/wi/winbox/package.nix`)

I would be in favour to package `winbox4` the same way `winbox3` is packaged (not in `pkgs/by-name`), then, when `winbox4` is out of beta, move it to `pkgs/by-name`.
