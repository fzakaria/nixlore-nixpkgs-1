From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenlayer: init at 0.5.0
Date: Mon, 20 Nov 2023 22:51:19 +0000
Message-ID: <267696.c1819932999@nixpkgs.nixlore.dev>
In-Reply-To: <267696@nixpkgs.nixlore.dev>
References: <267696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267696#issuecomment-1819932999
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, it is missing its entry on `pkgs/top-level/all-packages.nix`. This is why the checks are not listing the package outputs.

Here in [README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md?plain=1#L6) has been said that it isn't necessary to add packages from `pkgs/by-name` folder to `all-packages.nix`. It is necessary?
