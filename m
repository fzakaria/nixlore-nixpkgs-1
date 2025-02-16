From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alertmanager-gotify-bridge: init at 2.3.2
Date: Sun, 16 Feb 2025 21:15:06 +0000
Message-ID: <378055.rc1957416246@nixpkgs.nixlore.dev>
In-Reply-To: <378055.patch.a91972821330@nixpkgs.nixlore.dev>
References: <378055@nixpkgs.nixlore.dev> <378055.patch.a91972821330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378055#discussion_r1957416246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager-gotify-bridge.nix b/nixos/modules/services/monitoring/prometheus/alertmanager-gotify-bridge.nix
> @@ -0,0 +1,194 @@
> [...]
> +    };
> +    priorityAnnotation = mkOption {
> +      type = types.str;
> +      default = "priority";
> +      description = "Annotation holding the priority of the alert.";
> +    };
> +    timeout = mkOption {
> +      type = types.int;

```suggestion
      type = types.ints.positive;
```
