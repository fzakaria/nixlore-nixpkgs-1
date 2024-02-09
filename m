From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.qpsolvers: specify optional dependencies
Date: Fri, 09 Feb 2024 03:19:56 +0000
Message-ID: <287076.c1935277872@nixpkgs.nixlore.dev>
In-Reply-To: <287076@nixpkgs.nixlore.dev>
References: <287076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287076#issuecomment-1935277872
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin is [failing](https://logs.ofborg.org/?attempt_id=451cc2e5-582f-43d1-adbd-8b14f7c837dc&key=nixos%2Fnixpkgs.287076) at osqp while hydra is [succeeding](https://hydra.nixos.org/build/248880387) as does the [closed pr](https://github.com/NixOS/nixpkgs/pull/286802/checks?check_run_id=21349293430).
strange
