From: "importantblimp" <importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/input-method: deprecate .enabled option; add .type and .enable options
Date: Sun, 12 May 2024 08:58:45 +0000
Message-ID: <310708.rc1597586202@nixpkgs.nixlore.dev>
In-Reply-To: <310708.patch.bcc7eff2c580@nixpkgs.nixlore.dev>
References: <310708@nixpkgs.nixlore.dev> <310708.patch.bcc7eff2c580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310708#discussion_r1597586202
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/default.md b/nixos/modules/i18n/input-method/default.md
> @@ -81,7 +82,8 @@ The following snippet can be used to configure Fcitx:
>  ```nix
>  {
>    i18n.inputMethod = {
> -    enabled = "fcitx5";

Although I've updated the documentation for all of the input methods
