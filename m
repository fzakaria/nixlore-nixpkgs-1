From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/filesender: init
Date: Sun, 21 Apr 2024 21:28:21 +0000
Message-ID: <305132.rc1573923177@nixpkgs.nixlore.dev>
In-Reply-To: <305132.patch.d58b11c1e0ae@nixpkgs.nixlore.dev>
References: <305132@nixpkgs.nixlore.dev> <305132.patch.d58b11c1e0ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305132#discussion_r1573923177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filesender.nix b/nixos/modules/services/web-apps/filesender.nix
> @@ -0,0 +1,261 @@
> [...]
> +        freeformType = format.type;
> +        options = {
> +          site_url = mkOption {
> +            type = types.str;
> +            description = "Site URL. Used in emails, to build URLs for logging in, logging out, build URL for upload endpoint for web workers, to include scripts etc.";
> +          };
> +          admin = mkOption {
> +            type = types.str;

```suggestion
            type = types.commas;
```
