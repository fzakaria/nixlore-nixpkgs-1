From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcl: fix configurePhase with withCuda=true
Date: Mon, 18 Dec 2023 16:18:09 +0000
Message-ID: <275092.c1860944124@nixpkgs.nixlore.dev>
In-Reply-To: <275092@nixpkgs.nixlore.dev>
References: <275092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275092#issuecomment-1860944124
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @al3xtjames!

Unrelated to this PR, but we should probably mark the `x86_64-darwin` build as broken ([ofborg](https://logs.ofborg.org/?key=nixos/nixpkgs.275092&attempt_id=70cc3cfb-93e8-46b4-976d-e174f7413d91), [hydra](https://hydra.nixos.org/job/nixpkgs/trunk/pcl.x86_64-darwin))
