From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onagre doesn't start under XFCE
Date: Wed, 25 Oct 2023 10:59:38 +0000
Message-ID: <263224.c1779014174@nixpkgs.nixlore.dev>
In-Reply-To: <263224@nixpkgs.nixlore.dev>
References: <263224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263224#issuecomment-1779014174
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in the meantime, you can create an override in your config by using a-kenji's fix while waiting for the PR to be updated and merged

Do you mean adding [the fixed package file](https://github.com/NixOS/nixpkgs/blob/1c1647d825f122628f3dd84ae2689fc9203e6d9c/pkgs/applications/misc/onagre/default.nix) somewhere in my filesystem and importing it from my `/etc/nixos/configuration.nix` using `callPackage`? Or there is some other, less verbose way?
