From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: robotframework-browserlibrary
Date: Tue, 24 Jun 2025 17:43:57 +0000
Message-ID: <292321.c3001351060@nixpkgs.nixlore.dev>
In-Reply-To: <292321@nixpkgs.nixlore.dev>
References: <292321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292321#issuecomment-3001351060
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may give it a try (I'm not an expert), but in the meantime I've use robotframevork with NixOs without much issue after enabling nix-ld (cf wiki for list of default packages that work well for me), then I just used a regular venv, the only thing is that python will not use automatically the loaders of nix-ld, so you need to run `export LD_LIBRARY_PATH=$NIX_LD_LIBRARY_PATH` as explained in nix-ld doc. I run this automatically in vscode thanks to direnv.
