From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Wed, 12 Feb 2025 23:30:34 +0000
Message-ID: <378966.rc1953551398@nixpkgs.nixlore.dev>
In-Reply-To: <378966.patch.ce90b7889c4a@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.patch.ce90b7889c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1953551398
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-alertmanager.nix b/nixos/modules/services/matrix/matrix-alertmanager.nix
> @@ -0,0 +1,89 @@
> [...]
> +    };
> +    tokenFile = lib.mkOption {
> +      type = lib.types.path;
> +      description = "File that contains a valid Matrix token for the Matrix user.";
> +    };
> +    secretFile = lib.mkOption {
> +      type = lib.types.path;
> +      description = "File that contains a secret for the Aletmanager webhook.";

```suggestion
      description = "File that contains a secret for the Alertmanager webhook.";
```
