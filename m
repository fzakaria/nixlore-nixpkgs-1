From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Mon, 30 Mar 2026 05:20:42 +0000
Message-ID: <333546.rc3007596760@nixpkgs.nixlore.dev>
In-Reply-To: <333546.rc3006874675@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev> <333546.rc3006874675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#discussion_r3007596760
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -1,29 +1,372 @@
> [...]
> +      Description = "Simple macOS system monitor in your menu bar";
> +      LSApplicationCategoryType = "public.app-category.utilities";
> +      LSMinimumSystemVersion = "11.0";
> +      LSUIElement = true;
> +      NSAppTransportSecurity = {
> +        NSAllowsArbitraryLoads = true;
> +      };
> +      NSBluetoothAlwaysUsageDescription = "This permission allows obtaining battery level of Bluetooth devices";

Should work now
