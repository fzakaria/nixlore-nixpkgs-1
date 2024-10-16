From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: norisk-client
Date: Wed, 16 Oct 2024 17:56:17 +0000
Message-ID: <348132.c2417528320@nixpkgs.nixlore.dev>
In-Reply-To: <348132@nixpkgs.nixlore.dev>
References: <348132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348132#issuecomment-2417528320
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to put this into `pkgs/by-name/no/noriskclient-launcher/package.nix`
and then run `nix-build -A noriskclient-launcher`
or `nix build .#noriskclient-launcher` if you prefer flakes

(note, you should be in the repo root when you run these commands)
