From: "clebs" <clebs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] supergfxctl-plasmoid: init at 2.0.0
Date: Thu, 30 May 2024 19:48:33 +0000
Message-ID: <315196.c2140759630@nixpkgs.nixlore.dev>
In-Reply-To: <315196@nixpkgs.nixlore.dev>
References: <315196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315196#issuecomment-2140759630
X-GitHub-Login: clebs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the package is not exposed. Please move it to `pkgs/by-name/su/supergfxctl-plasmoid/package.nix`.

(The old way would have been to add the package to `pkgs/top-level/all-packages.nix`, but this pattern is being phased out.)
