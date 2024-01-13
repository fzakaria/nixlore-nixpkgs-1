From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.buildFHSEnv.libtinfo: init
Date: Sat, 13 Jan 2024 09:23:20 +0000
Message-ID: <279844.c1890392487@nixpkgs.nixlore.dev>
In-Reply-To: <279844@nixpkgs.nixlore.dev>
References: <279844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279844#issuecomment-1890392487
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One issue with our ncurses package is that we put the unicode-enabled variant and the non-unicode variant in the same package. Does you test works better if you do this? https://github.com/nix-community/nix-environments/blob/6786fe88f0a45ed42417462b6cd4017172ce9802/envs/xilinx-vitis/shell.nix#L25
