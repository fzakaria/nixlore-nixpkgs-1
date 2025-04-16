From: "nikololiahim" <nikololiahim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multiple packages: crash on aarch64-linux
Date: Wed, 16 Apr 2025 09:56:00 +0000
Message-ID: <399133.c2809046294@nixpkgs.nixlore.dev>
In-Reply-To: <399133@nixpkgs.nixlore.dev>
References: <399133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399133#issuecomment-2809046294
X-GitHub-Login: nikololiahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the following command to update the raspberry pi remotely:
```
nixos-rebuild --target-host user@<ip> --use-remote-sudo --flake .#rpi switch
```
