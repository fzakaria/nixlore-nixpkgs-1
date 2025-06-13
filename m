From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: implement --transfer-mode flag
Date: Fri, 13 Jun 2025 19:56:40 +0000
Message-ID: <404789.c2971511067@nixpkgs.nixlore.dev>
In-Reply-To: <404789@nixpkgs.nixlore.dev>
References: <404789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404789#issuecomment-2971511067
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CC @r-vdp not sure if you have a use case for `--build-host <host1> --target-host <host2>`, but if you have can you test it with `--transfer-mode=bastion`?

Hmm, I mainly use `--target-host` by itself and rely on the remote build config to schedule builds on the build server.
I need to look at how `--build-host` works exactly.
