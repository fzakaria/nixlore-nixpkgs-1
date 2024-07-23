From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koboldcpp: fix CUDA_DOCKER_ARCH make flag
Date: Tue, 23 Jul 2024 15:57:30 +0000
Message-ID: <329426.c2245632909@nixpkgs.nixlore.dev>
In-Reply-To: <329426@nixpkgs.nixlore.dev>
References: <329426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329426#issuecomment-2245632909
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pkgs/by-name` check failure was [a problem on master](https://github.com/NixOS/nixpkgs/pull/329436), a rebase should fix it :)
