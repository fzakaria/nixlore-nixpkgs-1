From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vm build via linux-builder vm sometimes fails on macOS when copying files to nix-store-image
Date: Wed, 13 Mar 2024 16:07:30 +0000
Message-ID: <292737.c1994811372@nixpkgs.nixlore.dev>
In-Reply-To: <292737@nixpkgs.nixlore.dev>
References: <292737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292737#issuecomment-1994811372
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply, was busy with work. Anyway, thanks for your quick assessment, @roberth. I will prepare a corresponding pull request, incorporating some margin. The space computation also has [some margin](https://github.com/pitkling/nixpkgs/blob/ef4ac33318db2d9bd2c33ffb210f6cbb773b0ac9/nixos/lib/make-disk-image.nix#L481) that corresponds to [roughly 5%](https://github.com/pitkling/nixpkgs/blob/ef4ac33318db2d9bd2c33ffb210f6cbb773b0ac9/nixos/lib/make-disk-image.nix#L376-L381) of the calculated disk usage (which includes the storage reserved for the inodes). So for consistency I'll probably just take the same margin for the number of inodes.
