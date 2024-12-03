From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tornado: 6.4.1 -> 6.4.2
Date: Tue, 03 Dec 2024 13:16:42 +0000
Message-ID: <358574.c2514533687@nixpkgs.nixlore.dev>
In-Reply-To: <358574@nixpkgs.nixlore.dev>
References: <358574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358574#issuecomment-2514533687
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[nix-files-parseable-check](https://github.com/NixOS/nixpkgs/actions/runs/12140403557/job/33850109891?pr=358574#logs) complains `error: path '/home/runner/work/nixpkgs/nixpkgs/pkgs/development/python-modules/uv/default.nix' does not exist`, which seems unrelated to the changes in this PR. I'll rebase and see if the error persists.
