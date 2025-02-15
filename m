From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alertmanager-gotify-bridge: init at 2.3.2
Date: Sat, 15 Feb 2025 20:34:54 +0000
Message-ID: <378055.rc1957186876@nixpkgs.nixlore.dev>
In-Reply-To: <378055.patch.a91972821330@nixpkgs.nixlore.dev>
References: <378055@nixpkgs.nixlore.dev> <378055.patch.a91972821330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378055#discussion_r1957186876
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager-gotify-bridge.nix b/nixos/modules/services/monitoring/prometheus/alertmanager-gotify-bridge.nix
> @@ -0,0 +1,194 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = "Enables extended logs for debugging purposes. Should be disabled in productive mode.";
> +    };
> +    dispatchErrors = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = "When enabled, alerts will be tried to dispatch with a error-message regarding faulty templating or missing fields to help debugging.";

```suggestion
      description = "When enabled, alerts will be tried to dispatch with an error message regarding faulty templating or missing fields to help debugging.";
```
