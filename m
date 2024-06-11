From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.composable_kernel: compress `composable_kernel` using extra derivation
Date: Tue, 11 Jun 2024 13:26:04 +0000
Message-ID: <318926.c2160765352@nixpkgs.nixlore.dev>
In-Reply-To: <318926@nixpkgs.nixlore.dev>
References: <318926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318926#issuecomment-2160765352
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 318926` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- rocmPackages.migraphx
- rocmPackages_6.migraphx

  2 packages built:

- rocmPackages.composable_kernel (rocmPackages_6.composable_kernel)
- rocmPackages.miopen (rocmPackages.miopen-hip ,rocmPackages_6.miopen ,rocmPackages_6.miopen-hip)
