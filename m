From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rebuildable system & appliance
Date: Thu, 26 Oct 2023 09:22:33 +0000
Message-ID: <263462.rc1372857813@nixpkgs.nixlore.dev>
In-Reply-To: <263462.patch.b3c1d8c9aea8@nixpkgs.nixlore.dev>
References: <263462@nixpkgs.nixlore.dev> <263462.patch.b3c1d8c9aea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263462#discussion_r1372857813
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activatable-system.nix b/nixos/modules/system/activation/activatable-system.nix
> @@ -60,6 +62,17 @@ in
>          do, but for image based systems, this may not be needed or not be desirable.
>        '';
>      };
> +    system.rebuildable = lib.mkOption {

```suggestion
    system.switch.enable = lib.mkOption {
```
