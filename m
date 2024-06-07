From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tensordict: disable flaky test
Date: Fri, 07 Jun 2024 22:42:55 +0000
Message-ID: <318111.c2155662051@nixpkgs.nixlore.dev>
In-Reply-To: <318111@nixpkgs.nixlore.dev>
References: <318111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318111#issuecomment-2155662051
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 318111` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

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
