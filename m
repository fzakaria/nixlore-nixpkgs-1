From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Sat, 22 Feb 2025 10:54:39 +0000
Message-ID: <362637.c2676145821@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#issuecomment-2676145821
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To summarise my testing:

on aarch64-darwin, it builds and runs. Visual markdown mode as well. The only hiccup is that the system BLAS is used instead of the nix BLAS.

on aarch64-linux (non NixOS, Ubuntu), it builds, but needs https://github.com/NixOS/nixpkgs/issues/121694#issuecomment-2159420924 to run. Visual markdown mode runs.
