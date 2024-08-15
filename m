From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tea: Install shell completions for bash, zsh and fish
Date: Thu, 15 Aug 2024 15:47:07 +0000
Message-ID: <334848.c2291578045@nixpkgs.nixlore.dev>
In-Reply-To: <334848@nixpkgs.nixlore.dev>
References: <334848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334848#issuecomment-2291578045
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of using the completions that are in contrib, you could use the generation in the binary for each of the shells. Similar to how golangci-lint does it: https://sourcegraph.com/github.com/NixOS/nixpkgs/-/blob/pkgs/development/tools/golangci-lint/default.nix?L28-32
