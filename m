From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana-agent: remove
Date: Wed, 02 Apr 2025 16:06:56 +0000
Message-ID: <395514.rc2025165046@nixpkgs.nixlore.dev>
In-Reply-To: <395514.patch.28b1639d5790@nixpkgs.nixlore.dev>
References: <395514@nixpkgs.nixlore.dev> <395514.patch.28b1639d5790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395514#discussion_r2025165046
X-GitHub-Login: emilylange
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

```suggestion
    ] "The grafana-agent module has been removed. Consider migrating to `grafana-alloy` (`services.alloy.enable`). See <https://grafana.com/docs/alloy/latest/set-up/migrate/>")
```
