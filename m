From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udisks2: add package option
Date: Wed, 06 Mar 2024 11:09:58 +0000
Message-ID: <293495.c1980627057@nixpkgs.nixlore.dev>
In-Reply-To: <293495@nixpkgs.nixlore.dev>
References: <293495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293495#issuecomment-1980627057
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I didn't test an overlay because I was assuming it would lead to rebuilds of huge parts of the graphical stack. Apparently not, in my case in fact it rebuilds nothing at all.

Still, package options for services are always great to have because it makes replacing the package the service should use straightforward. In this case, you need to at least figure out if pkgs.udisks or pkgs.udisks2 is the right one to replace because one is an alias to the other. You can't do that without looking at all-packages.nix.
