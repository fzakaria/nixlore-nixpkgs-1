From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wideriver: init at 1.1.0
Date: Mon, 20 May 2024 19:53:40 +0000
Message-ID: <311935.r2066916443@nixpkgs.nixlore.dev>
In-Reply-To: <311935@nixpkgs.nixlore.dev>
References: <311935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311935#pullrequestreview-2066916443
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Currently, the package is not exposed. Please move it to `pkgs/by-name/wi/wideriver/package.nix`.

(The old way would have been to add the package to `pkgs/top-level/all-packages.nix`, but this pattern is being phased out.)
