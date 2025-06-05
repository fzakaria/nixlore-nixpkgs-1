From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Thu, 05 Jun 2025 16:06:08 +0000
Message-ID: <400194.rc2129199011@nixpkgs.nixlore.dev>
In-Reply-To: <400194.patch.4b153aad5d36@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev> <400194.patch.4b153aad5d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#discussion_r2129199011
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,210 @@
> [...]
> +    (mkRenamedOptionModule
> +      [ "services" "draupnir" "homeserverUrl" ]
> +      [ "services" "draupnir" "settings" "homeserverUrl" ]
> +    )
> +    (mkRenamedOptionModule
> +      [ "services" "draupnir" "managementRoom" ]
> +      [ "services" "draupnir" "settings" "managementRoom" ]
> +    )

RFC 42 for those coming from `services.mjolnir`.
