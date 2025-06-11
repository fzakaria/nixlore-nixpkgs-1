From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove Perl-based switch-to-configuration
Date: Wed, 11 Jun 2025 16:01:42 +0000
Message-ID: <414882.rc2140559253@nixpkgs.nixlore.dev>
In-Reply-To: <414882.rc2139932710@nixpkgs.nixlore.dev>
References: <414882@nixpkgs.nixlore.dev> <414882.rc2139932710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414882#discussion_r2140559253
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/README.md b/pkgs/by-name/sw/switch-to-configuration-ng/README.md
> @@ -1,6 +1,6 @@
>  # switch-to-configuration-ng
>  
> -This program is a reimplementation of [switch-to-configuration](/nixos/modules/system/activation/switch-to-configuration.pl) in Rust. The goal is to be compatible in as many ways as possible to the original implementation, at least as long as the original is still in nixpkgs. Any behavioral modifications to this program should also be implemented in the original, and vice versa.
> +This program is a reimplementation of switch-to-configuration.pl in Rust. The goal is to be compatible in as many ways as possible to the original implementation, at least as long as the original is still in nixpkgs. Any behavioral modifications to this program should also be implemented in the original, and vice versa.

Totally agree, changed to have a small snippet on what it does, plus a link to some existing docs, which are likely to change now that stc-ng no longer has to worry about being consistent with existing logic. BTW, is there a preferred way to link to the docs under `nixos/doc/manual`? I'm assuming linking to the rendered variant might be better here.
