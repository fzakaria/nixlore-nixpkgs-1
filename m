From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catalyst-browser: init at 3.9.4
Date: Tue, 05 Nov 2024 20:31:55 +0000
Message-ID: <350552.c2458099507@nixpkgs.nixlore.dev>
In-Reply-To: <350552@nixpkgs.nixlore.dev>
References: <350552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350552#issuecomment-2458099507
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to go to the Nixpkgs root directory, run `nix-shell`, then:
nixfmt 'pkgs/by-name/ca/catalyst/package.nix'
