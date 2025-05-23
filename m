From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrysalis: init module
Date: Fri, 23 May 2025 18:47:44 +0000
Message-ID: <410253.rc2105235351@nixpkgs.nixlore.dev>
In-Reply-To: <410253.patch.b14a77638b78@nixpkgs.nixlore.dev>
References: <410253@nixpkgs.nixlore.dev> <410253.patch.b14a77638b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410253#discussion_r2105235351
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chrysalis.nix b/nixos/modules/programs/chrysalis.nix
> @@ -0,0 +1,37 @@
> [...]
> +    programs.chrysalis = {
> +      enable = lib.mkOption {
> +        default = false;
> +        description = ''
> +          Whether to enable Chrysalis and configure udev.
> +        '';
> +        type = lib.types.bool;
> +      };

```suggestion
      enable = lib.mkEnableOption "Chrysalis";
```
