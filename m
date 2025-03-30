From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Sun, 30 Mar 2025 10:24:28 +0000
Message-ID: <354032.rc2020118212@nixpkgs.nixlore.dev>
In-Reply-To: <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2020118212
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/proxy.nix b/nixos/modules/services/networking/netbird/proxy.nix
> @@ -0,0 +1,106 @@
> [...]
> +    dashboardAddress = mkOption {
> +      type = str;
> +      description = "The external address to reach the dashboard.";
> +    };
> +
> +    domain = mkOption {
> +      type = str;
> +      description = "The public domain to reach the proxy";

```suggestion
      description = "Public DNS domain name to reach the proxy";
```

"Public domain" triggers association with licensing, and I suggest avoiding distraction to readers even if it's ever so slight.
