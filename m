From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] segger-jlink: 796b -> 796k, segger-jlink-headless: init, plus misc changes
Date: Tue, 18 Jun 2024 11:30:31 +0000
Message-ID: <319342.c2175873558@nixpkgs.nixlore.dev>
In-Reply-To: <319342@nixpkgs.nixlore.dev>
References: <319342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319342#issuecomment-2175873558
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `nrfconnect` work with the new `segger-jlink-headless` as a dependency? Then I suggest to use that, see https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/nr/nrfconnect/package.nix#L23 . After this PR is tested and merged, I will also update #214195 .
