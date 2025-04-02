From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana-agent: remove
Date: Wed, 02 Apr 2025 20:45:44 +0000
Message-ID: <395514.rc2025571464@nixpkgs.nixlore.dev>
In-Reply-To: <395514.rc2025165046@nixpkgs.nixlore.dev>
References: <395514@nixpkgs.nixlore.dev> <395514.rc2025165046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395514#discussion_r2025571464
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -143,6 +143,10 @@ in
>      ] "The fourStoreEndpoint module has been removed")
>      (mkRemovedOptionModule [ "services" "fprot" ] "The corresponding package was removed from nixpkgs.")
>      (mkRemovedOptionModule [ "services" "frab" ] "The frab module has been removed")
> +    (mkRemovedOptionModule [
> +      "services"
> +      "grafana-agent"
> +    ] "The grafana-agent module has been removed, switch to Grafana Alloy.")

Done
