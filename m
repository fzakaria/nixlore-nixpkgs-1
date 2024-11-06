From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nosqlbooster: init at 8.1.9
Date: Wed, 06 Nov 2024 08:16:45 +0000
Message-ID: <317454.r2417519788@nixpkgs.nixlore.dev>
In-Reply-To: <317454@nixpkgs.nixlore.dev>
References: <317454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317454#pullrequestreview-2417519788
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Make sure to format the new package file.
Go to the Nixpkgs root directory, run `nix-shell`, then:
nixfmt 'pkgs/by-name/no/nosql-booster/package.nix'
