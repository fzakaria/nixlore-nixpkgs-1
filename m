From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: init
Date: Thu, 02 Nov 2023 05:06:01 +0000
Message-ID: <264331.rc1379597215@nixpkgs.nixlore.dev>
In-Reply-To: <264331.patch.ad277ea47e17@nixpkgs.nixlore.dev>
References: <264331@nixpkgs.nixlore.dev> <264331.patch.ad277ea47e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264331#discussion_r1379597215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -0,0 +1,394 @@
> [...]
> +    publish = {
> +      enable = mkEnableOption "substitute server for your Guix store directory";
> +
> +      generateKeyPair = mkOption {
> +        type = types.bool;
> +        description = ''
> +          Whether to enable generating signing keys in {file}`/etc/guix` which
> +          is required to initialize a substitute server. Otherwise, you can

```suggestion
          are required to initialize a substitute server. Otherwise
```
