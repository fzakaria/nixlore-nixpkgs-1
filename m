From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grpc: 1.62.1 -> 1.66.1
Date: Wed, 16 Oct 2024 14:10:25 +0000
Message-ID: <338875.c2416962813@nixpkgs.nixlore.dev>
In-Reply-To: <338875@nixpkgs.nixlore.dev>
References: <338875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338875#issuecomment-2416962813
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very sorry to hear that. I'm not aware of what python packages needs to be updated with grpc. I see that there is already a PR (https://github.com/NixOS/nixpkgs/pull/346850) that updates `python312Packages.grpcio`, however, I will open a PR that extends the [comment](https://github.com/NixOS/nixpkgs/blob/6b1ffdb0976ac367aeea173b8e69de62828a4ca7/pkgs/development/libraries/grpc/default.nix#L26) of packages that should always be updated with grpc.

Edit: Added in https://github.com/NixOS/nixpkgs/pull/349050
