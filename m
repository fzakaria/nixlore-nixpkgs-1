From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tensorflow and grpcio
Date: Tue, 23 Jul 2024 11:05:32 +0000
Message-ID: <329378.c2244930064@nixpkgs.nixlore.dev>
In-Reply-To: <329378@nixpkgs.nixlore.dev>
References: <329378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329378#issuecomment-2244930064
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`grpc` for `python3Packages.tensorflow` gets overriden in `pkgs/top-level/python-packages.nix:14946`.
