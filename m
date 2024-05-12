From: "importantblimp" <importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/input-method: deprecate .enabled option; add .type and .enable options
Date: Sun, 12 May 2024 08:58:08 +0000
Message-ID: <310708.rc1597586095@nixpkgs.nixlore.dev>
In-Reply-To: <310708.patch.bcc7eff2c580@nixpkgs.nixlore.dev>
References: <310708@nixpkgs.nixlore.dev> <310708.patch.bcc7eff2c580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310708#discussion_r1597586095
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/ibus.section.md b/doc/packages/ibus.section.md
> @@ -11,7 +11,8 @@ On NixOS, you need to explicitly enable `ibus` with given engines before customi
>  ```nix
>  { pkgs, ... }: {
>    i18n.inputMethod = {
> -    enabled = "ibus";

I've intentionally left the other test (`nixos/tests/fcitx5/default.nix`, not present in this review) using `enabled` to have a test for the backwards compatibility of this change
