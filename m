From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dae: add service `after`
Date: Tue, 06 Aug 2024 05:29:27 +0000
Message-ID: <330896.c2270415146@nixpkgs.nixlore.dev>
In-Reply-To: <330896@nixpkgs.nixlore.dev>
References: <330896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330896#issuecomment-2270415146
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These two has included in [upstream](https://github.com/daeuniverse/dae/blob/4717fa2cdcc5f8925c1759cbabf5cb0e2eaf7ed7/install/dae.service#L4-L5) and been [installed](https://github.com/NixOS/nixpkgs/blob/36e179fb99589bee53eba85cc9cad03689cfebd8/pkgs/tools/networking/dae/default.nix#L44) and [configured](https://github.com/NixOS/nixpkgs/blob/36e179fb99589bee53eba85cc9cad03689cfebd8/nixos/modules/services/networking/dae.nix#L102) in nixos module, it should work. Is there any trouble in the start progress?

You could verify this by `systemctl cat dae`.
