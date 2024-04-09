From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Tue, 09 Apr 2024 16:01:40 +0000
Message-ID: <302136.rc1557911228@nixpkgs.nixlore.dev>
In-Reply-To: <302136.patch.7531099464e3@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.patch.7531099464e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1557911228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,356 @@
> [...]
> +              Top level option governing Firefly's behaviour. This is best left
> +              at "local".
> +            '';
> +          };
> +          APP_URL = mkOption {
> +            description = mdDoc ''
> +              The root URL that you want to host Firefly III on. All URLs
> +              in Firefly III will be generated using this value.

```suggestion
              The root URL that you want to host Firefly III on.
              All URLs in Firefly III will be generated using this value.
```
Lets make this easy to read for everyone
