From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flake: fix `nix flake check --all-systems --no-build` again
Date: Wed, 02 Apr 2025 19:02:19 +0000
Message-ID: <395520.c2773449874@nixpkgs.nixlore.dev>
In-Reply-To: <395520@nixpkgs.nixlore.dev>
References: <395520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395520#issuecomment-2773449874
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval is failing on master probably due to this

https://github.com/NixOS/nixpkgs/actions/runs/14227250942/job/39869618488
