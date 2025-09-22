From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foldit: init at 52
Date: Mon, 22 Sep 2025 19:25:06 +0000
Message-ID: <390321.c3321015942@nixpkgs.nixlore.dev>
In-Reply-To: <390321@nixpkgs.nixlore.dev>
References: <390321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390321#issuecomment-3321015942
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I made more changes after the reviews because I found that the upstream seems to have made it more difficult to play on NixOS. Now `$out/bin/Foldit` is a script that sets up an execution environment by symlinking files from nix store to `$XDG_DATA_HOME/Foldit` and then use an FHS env wrapper to launch the game there.
