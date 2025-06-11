From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove Perl-based switch-to-configuration
Date: Wed, 11 Jun 2025 11:48:26 +0000
Message-ID: <414882.rc2139932710@nixpkgs.nixlore.dev>
In-Reply-To: <414882.patch.c59d4343f9b1@nixpkgs.nixlore.dev>
References: <414882@nixpkgs.nixlore.dev> <414882.patch.c59d4343f9b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414882#discussion_r2139932710
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/README.md b/pkgs/by-name/sw/switch-to-configuration-ng/README.md
> @@ -1,6 +1,6 @@
>  # switch-to-configuration-ng
>  
> -This program is a reimplementation of [switch-to-configuration](/nixos/modules/system/activation/switch-to-configuration.pl) in Rust. The goal is to be compatible in as many ways as possible to the original implementation, at least as long as the original is still in nixpkgs. Any behavioral modifications to this program should also be implemented in the original, and vice versa.
> +This program is a reimplementation of switch-to-configuration.pl in Rust. The goal is to be compatible in as many ways as possible to the original implementation, at least as long as the original is still in nixpkgs. Any behavioral modifications to this program should also be implemented in the original, and vice versa.

```suggestion
This program is a reimplementation of the old `switch-to-configuration.pl` in Rust.
```
