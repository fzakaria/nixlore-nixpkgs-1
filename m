From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: remove domenkozar from maintainers
Date: Tue, 10 Jun 2025 15:08:00 +0000
Message-ID: <415576.c2959629887@nixpkgs.nixlore.dev>
In-Reply-To: <415576@nixpkgs.nixlore.dev>
References: <415576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415576#issuecomment-2959629887
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as you are notably keeping `cachix` and `devenv`, so it is a welcome change.

Domen continues to be `meta.maintainers` of `cachix`, `devenv`, `nixos/cachix-agent` and `nixos/cachix-watch-store`.

Also note that this PR not only needs to be formatted, the commit message is also not complying with our [commit message guidelines](https://github.com/NixOS/nixpkgs/blob/8a2b1ea115f696904d5b8e2960867adc0f697426/CONTRIBUTING.md#commit-conventions).

Domen has a history of disregarding that as well:

 - 9598063d6873884bda8f5568adb6eb2babddc77c via NixOS/nixpkgs#301728
 - bc98a9a450ad9aa1499b3a0cac5fb580fd5f6fd6, 03a44807b40dccc8081a3e03f07292aaefa7a745, b2ccdee12406b216609174e7d9ac7ec3bc907241 via NixOS/nixpkgs#279413
 - 5cf6feecdd96cc747955f68364c85e6489aee228 via NixOS/nixpkgs#248509
