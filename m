From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vale-ls: path to vale is hardcoded
Date: Sat, 22 Feb 2025 23:05:03 +0000
Message-ID: <383832.c2676440528@nixpkgs.nixlore.dev>
In-Reply-To: <383832@nixpkgs.nixlore.dev>
References: <383832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383832#issuecomment-2676440528
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be fixed by changing the `--prefix` to `--suffix` https://github.com/NixOS/nixpkgs/blob/2abedfc19400b48fd0d5bd03c7018052b3b97a59/pkgs/by-name/va/vale-ls/package.nix#L59
