From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xone: enable xpad-noone by default
Date: Tue, 29 Apr 2025 14:19:21 +0000
Message-ID: <396794.rc2066663396@nixpkgs.nixlore.dev>
In-Reply-To: <396794.patch.ef059726f1c2@nixpkgs.nixlore.dev>
References: <396794@nixpkgs.nixlore.dev> <396794.patch.ef059726f1c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396794#discussion_r2066663396
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -477,6 +477,8 @@
>  
>  - [`system.stateVersion`](#opt-system.stateVersion) is now validated and must be in the `"YY.MM"` format, ideally corresponding to a prior NixOS release.
>  
> +- [`hardware.xone.enable`](options.html#opt-hardware-xone-enable) will also enable [`hardware.xpad-noone`](options.html#opt-hardware-xpad-noone-enable) to provide Xbox 360 driver by default.

```suggestion
- [`hardware.xone`](options.html#opt-hardware.xone.enable) will also enable [`hardware.xpad-noone`](options.html#opt-hardware.xpad-noone.enable) to provide Xbox 360 driver by default.
```
