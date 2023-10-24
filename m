From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix --install-bootloader flag with systemd-run
Date: Tue, 24 Oct 2023 10:27:40 +0000
Message-ID: <262724.c1776940609@nixpkgs.nixlore.dev>
In-Reply-To: <262724@nixpkgs.nixlore.dev>
References: <262724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262724#issuecomment-1776940609
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most tests don't use a boot loader but boot into the kernel directly. I think it would have to enable [virtualisation.useBootLoader](https://search.nixos.org/options?channel=unstable&show=virtualisation.useBootLoader&from=0&size=50&sort=relevance&type=packages&query=usebootloader). To get a `nixos-disk-image`.
