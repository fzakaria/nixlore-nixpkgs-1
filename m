From: "zane" <zane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clash between awscli2 and ansible
Date: Thu, 01 Feb 2024 22:15:47 +0000
Message-ID: <284753.c1922361422@nixpkgs.nixlore.dev>
In-Reply-To: <284753@nixpkgs.nixlore.dev>
References: <284753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284753#issuecomment-1922361422
X-GitHub-Login: zane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce with `dvc` instead of `ansible`: `nix-shell -p dvc awscli2 --run "aws version"`
