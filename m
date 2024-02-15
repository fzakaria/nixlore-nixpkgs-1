From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restinio_0_6: init at 0.6.19
Date: Thu, 15 Feb 2024 10:10:48 +0000
Message-ID: <288997.c1945757348@nixpkgs.nixlore.dev>
In-Reply-To: <288997@nixpkgs.nixlore.dev>
References: <288997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288997#issuecomment-1945757348
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you put the old expression into `pkgs/by-name/re/restino_0_6/package.nix` and override `opendht` and `jami` in `all-packages.nix` as described in https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults.
