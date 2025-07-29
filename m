From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix-prefetch-scripts: add nix-prefetch-fossil
Date: Tue, 29 Jul 2025 19:20:21 +0000
Message-ID: <407091.c3133751154@nixpkgs.nixlore.dev>
In-Reply-To: <407091@nixpkgs.nixlore.dev>
References: <407091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407091#issuecomment-3133751154
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully updated althttpd with the update infrastructure:
```
$ nix-shell maintainers/scripts/update.nix --argstr package althttpd                                 

Going to be running update for following packages:
 - althttpd-unstable-2023-08-12

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - althttpd-unstable-2023-08-12: UPDATING ...
 - althttpd-unstable-2023-08-12: DONE.

Packages updated!
```
