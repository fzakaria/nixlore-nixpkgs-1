From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-rpi-6.6.31-stable_20240529-modules-shrunk
Date: Sat, 28 Sep 2024 08:04:51 +0000
Message-ID: <344963.c2380559167@nixpkgs.nixlore.dev>
In-Reply-To: <344963@nixpkgs.nixlore.dev>
References: <344963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344963#issuecomment-2380559167
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround:

```nix
boot.initrd.systemd.tpm2.enable = false;
```

Perhaps we can just do this in nixos-hardware?
