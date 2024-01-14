From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [jupyter-notebook] regression: command mode keyboard shortcuts broke with jupyterlab-4.0.7
Date: Sun, 14 Jan 2024 02:47:11 +0000
Message-ID: <280539.c1890829575@nixpkgs.nixlore.dev>
In-Reply-To: <280539@nixpkgs.nixlore.dev>
References: <280539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280539#issuecomment-1890829575
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked with the following command, and I can confirm that it works fine on master.
`nix-shell -p 'python311.withPackages (ps: with ps; [notebook])' -I nixpkgs=. --run "jupyter notebook"`

Perhaps the implicit version mismatch in jupyter was resolved when staging-next was merged into master.
