From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-optimus: blacklist "nvidia_uvm"
Date: Thu, 19 Jun 2025 20:42:20 +0000
Message-ID: <396074.c2989114893@nixpkgs.nixlore.dev>
In-Reply-To: <396074@nixpkgs.nixlore.dev>
References: <396074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396074#issuecomment-2989114893
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://man.archlinux.org/man/core/kmod/modprobe.8.en#DESCRIPTION it seems `-` and `_` make no difference, as `modprobe.d` will normalize the name anyway. The module is named `nvidia_uvm` on my system, but the rest of this nixos module uses `-`. LGTM
