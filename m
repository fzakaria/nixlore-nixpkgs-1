From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] install-grub: add missing rmtree
Date: Thu, 20 Feb 2025 02:28:03 +0000
Message-ID: <383269.c2670310523@nixpkgs.nixlore.dev>
In-Reply-To: <383269@nixpkgs.nixlore.dev>
References: <383269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383269#issuecomment-2670310523
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maotseantonio  It is merged but it's only in the master branch so far, (you can check the progress [here](https://nixpk.gs/pr-tracker.html?pr=383269)) so if you wanted have the fix you'll need to override your nixpkgs input to point to the master branch, which if you use flakes you can temporarily override the lockfile like so:
```console
nix flake lock --override-input nixpkgs github:nixos/nixpkgs
```
