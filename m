From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pinocchio: 2.7.1 -> 3.0.0
Date: Thu, 06 Jun 2024 15:51:40 +0000
Message-ID: <315303.c2152867279@nixpkgs.nixlore.dev>
In-Reply-To: <315303@nixpkgs.nixlore.dev>
References: <315303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315303#issuecomment-2152867279
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build passes on both Darwin on Hydra, but not on aarch64-linux. Should we disable `test-cpp-algorithm-utils-force` for now since it's flaky enough? https://hydra.nixos.org/job/nixpkgs/trunk/pinocchio.aarch64-linux
