From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Thu, 05 Dec 2024 15:53:09 +0000
Message-ID: <353651.rc1871633265@nixpkgs.nixlore.dev>
In-Reply-To: <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1871633265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,299 @@
> [...]
> +              If you would like registration only via token reg, please configure
> +              `registration_token` or `registration_token_file`.
> +            '';
> +          };
> +          global.allow_encryption = lib.mkOption {
> +            type = lib.types.bool;
> +            default = true;
> +            description = "Whether new encrypted rooms can be created. Note: existing rooms will continue to work.";

```suggestion
            description = "Whether new encrypted rooms can be created. Existing rooms are not affected by this setting.";
```
