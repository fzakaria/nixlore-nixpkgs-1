From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optinix: init at 0.1.1
Date: Sat, 20 Jul 2024 12:31:04 +0000
Message-ID: <326261.r2189973610@nixpkgs.nixlore.dev>
In-Reply-To: <326261@nixpkgs.nixlore.dev>
References: <326261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326261#pullrequestreview-2189973610
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I was wondering why the nixpkgs-review did not build optinix, it is because the new package file needs to reside below the pkgs/by-name directory, e.g.: `mkdir -p pkgs/by-name/op/optinix/; git mv pkgs/tools/misc/optinix/default.nix pkgs/by-name/op/optinix/package.nix`
