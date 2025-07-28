From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nezha: init
Date: Mon, 28 Jul 2025 17:29:36 +0000
Message-ID: <364156.rc2237380092@nixpkgs.nixlore.dev>
In-Reply-To: <364156.patch.b5916099b2d6@nixpkgs.nixlore.dev>
References: <364156@nixpkgs.nixlore.dev> <364156.patch.b5916099b2d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364156#discussion_r2237380092
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/nezha.nix b/nixos/modules/services/monitoring/nezha.nix
> @@ -0,0 +1,183 @@
> [...]
> +          freeformType = settingsFormat.type;
> +
> +          options = {
> +            listenhost = lib.mkOption {
> +              type = lib.types.str;
> +              default = "127.0.0.1";
> +              description = ''
> +                Host on which the nezha web interface and grpc should listen

```suggestion
                Host on which the Nezha web interface and gRPC should listen.
```
