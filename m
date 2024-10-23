From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k8sgpt: 0.3.30 -> 0.3.41; move to by-name
Date: Wed, 23 Oct 2024 07:30:04 +0000
Message-ID: <348479.r2387566028@nixpkgs.nixlore.dev>
In-Reply-To: <348479@nixpkgs.nixlore.dev>
References: <348479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348479#pullrequestreview-2387566028
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your contribution!

Please recreate your commits according to https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions.
Additionally you can split bigger changes into multiple commits, for example a formatting change or a  `by-name` migration.

I'd encourage you to give `by-name` another try. When moving to `by-name`, you should delete both the package definition from `all-packages.nix`, and the old `default.nix` (in your case `pkgs/applications/networking/cluster/k8sgpt/default.nix`). See https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md for more.
