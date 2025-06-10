From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf_28: remove
Date: Tue, 10 Jun 2025 02:24:02 +0000
Message-ID: <414681.r2911792124@nixpkgs.nixlore.dev>
In-Reply-To: <414681@nixpkgs.nixlore.dev>
References: <414681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414681#pullrequestreview-2911792124
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Per [pkgs/README.md](pkgs/README.md), these changes should include the addition of an alias in [pkgs/top-level/aliases.nix](pkgs/top-level/aliases.nix).

Also, is there a reason you don't delete [pkgs/development/libraries/protobuf/28.nix](pkgs/development/libraries/protobuf/28.nix) too?

Finally, it would be nice to document the reason for removal (in the commit message and this pull request).
