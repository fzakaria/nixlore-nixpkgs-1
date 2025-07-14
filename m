From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Archipelago: 0.6.1 -> 0.6.2
Date: Mon, 14 Jul 2025 02:29:02 +0000
Message-ID: <424950.c3067576282@nixpkgs.nixlore.dev>
In-Reply-To: <424950@nixpkgs.nixlore.dev>
References: <424950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424950#issuecomment-3067576282
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need to close and open a new PR in order to clean up your commits, feel free to do so. However, you do need to run the nixpkgs formatter on your changes and also have a separate commit for adding yourself as a maintainer and updating the package. If you want to add a third removing the archipelago-minecraft package from `pkgs/top-level/all-packages.nix`, that's fine, but doing that in a separate PR would be just fine too!
