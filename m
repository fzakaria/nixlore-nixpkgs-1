From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tensordict: disable flaky test on aarch64-linux
Date: Sun, 09 Jun 2024 11:32:40 +0000
Message-ID: <318508.c2156454926@nixpkgs.nixlore.dev>
In-Reply-To: <318508@nixpkgs.nixlore.dev>
References: <318508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318508#issuecomment-2156454926
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 318508` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python311Packages.torchrl
- python311Packages.torchrl.dist
- python312Packages.tensordict
- python312Packages.tensordict.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist

  2 packages built:

- python311Packages.tensordict
- python311Packages.tensordict.dist
