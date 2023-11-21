From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenlayer: init at 0.5.0
Date: Tue, 21 Nov 2023 13:04:17 +0000
Message-ID: <267696.c1820888088@nixpkgs.nixlore.dev>
In-Reply-To: <267696@nixpkgs.nixlore.dev>
References: <267696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267696#issuecomment-1820888088
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here in [README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md?plain=1#L6) has been said that it isn't necessary to add packages from pkgs/by-name folder to all-packages.nix. It is necessary?

Never mind, I was basing myself on the error from ofborg-eval, but as there is no override, then it is not necessary.
