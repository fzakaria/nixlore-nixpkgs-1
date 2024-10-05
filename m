From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/release-notes: initial cleanup for 24.11
Date: Sat, 05 Oct 2024 00:55:07 +0000
Message-ID: <346059.rc1788449571@nixpkgs.nixlore.dev>
In-Reply-To: <346059.patch.29f24780ac0b@nixpkgs.nixlore.dev>
References: <346059@nixpkgs.nixlore.dev> <346059.patch.29f24780ac0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346059#discussion_r1788449571
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -572,41 +580,34 @@
> [...]
>  
> -- `security.pam.u2f` now follows RFC42.
> -  All module options are now settable through the freeform `.settings`.
> -
> -- Mikutter was removed because the package was broken and had no maintainers.
> -
> -- Gollum was upgraded to major version 6. Read their [migration notes](https://github.com/gollum/gollum/wiki/6.0-Release-Notes).
> +- `security.pam.u2f` now follows RFC42; all module options are now configurable through `security.pam.u2f.settings`.

It might be good to link [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md).
