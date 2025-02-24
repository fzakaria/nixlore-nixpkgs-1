From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-playground: init at 1.0.1
Date: Mon, 24 Feb 2025 08:46:07 +0000
Message-ID: <384171.r2636312711@nixpkgs.nixlore.dev>
In-Reply-To: <384171@nixpkgs.nixlore.dev>
References: <384171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384171#pullrequestreview-2636312711
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't put it in `python-modules` if it's not intended to be used as a Python module. I don't see there's any documentation indicating that there's a stable API for it, at least. Just put it in `pkgs/by-name` and you'll also able to merge r-ryantm updates yourself.
