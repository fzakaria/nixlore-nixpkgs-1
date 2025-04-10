From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] yaziPlugins: init
Date: Thu, 10 Apr 2025 00:28:48 +0000
Message-ID: <396196.c2791256979@nixpkgs.nixlore.dev>
In-Reply-To: <396196@nixpkgs.nixlore.dev>
References: <396196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396196#issuecomment-2791256979
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ~Running the update script with this command `nix-shell maintainers/scripts/update.nix --argstr package yaziPlugins.chmod` ([Which the docs suggest as the intended way](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#how-are-update-scripts-executed)) causes it to fail on line 28. Apparently the Github Token is not set when calling the script this way. The error is originating from my orginal draft, which I just ran directly. How are you executing the script?~
> 
> Edit: It seems like the Github Token not being set is my mistake. I am baffled by this, it did work with the `gh cli` before. It works after manually setting it.

GitHub token should be optional, if it is crashing when not present, that’s a bug. *Crashing just because its missing* I should say, it can crash due to the rate limiting errors.
