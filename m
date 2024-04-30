From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package rke2: request for improvements and documentation
Date: Tue, 30 Apr 2024 20:04:54 +0000
Message-ID: <305422.c2087003412@nixpkgs.nixlore.dev>
In-Reply-To: <305422@nixpkgs.nixlore.dev>
References: <305422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305422#issuecomment-2087003412
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may be confusing a package with a NixOS module. K3s has a NixOS module.

Rke2 might not have a NixOS module yet. No mention at:

> https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/services/cluster

Systemd declarations are usually done in the NixOS module.
