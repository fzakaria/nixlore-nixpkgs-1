From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: make state directory configurable
Date: Sun, 03 Mar 2024 23:05:16 +0000
Message-ID: <292851.rc1510421518@nixpkgs.nixlore.dev>
In-Reply-To: <292851.patch.5954b49408b6@nixpkgs.nixlore.dev>
References: <292851@nixpkgs.nixlore.dev> <292851.patch.5954b49408b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292851#discussion_r1510421518
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -58,6 +58,14 @@ in {
>        example = "/var/backup/vaultwarden";
>      };
>  
> +    stateDir = mkOption {
> +      type = str;

```suggestion
      type = path;
```
