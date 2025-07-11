From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_rpi: stable_2024100 -> stable_20250702
Date: Fri, 11 Jul 2025 14:55:14 +0000
Message-ID: <424330.r3010625472@nixpkgs.nixlore.dev>
In-Reply-To: <424330@nixpkgs.nixlore.dev>
References: <424330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424330#pullrequestreview-3010625472
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Prior art: https://github.com/NixOS/nixpkgs/pull/284391

We have the rule of no longer accepting any downstream kernel attributes as explained in `linux-kernels.nix`:

```
        # NOTE: PLEASE DO NOT ADD NEW DOWNSTREAM KERNELS TO NIXPKGS.
        # New vendor kernels should go to nixos-hardware instead.
        # e.g. https://github.com/NixOS/nixos-hardware/tree/master/microsoft/surface/kernel
```

For that reason, the rpi5 kernel exists in nixos-hardware already: https://github.com/NixOS/nixos-hardware/pull/927
