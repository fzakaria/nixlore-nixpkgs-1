From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-webapps: init at 0-unstable-2024-08-05
Date: Sun, 04 Aug 2024 14:33:14 +0000
Message-ID: <322226.rc1703232311@nixpkgs.nixlore.dev>
In-Reply-To: <322226.patch.478f276fa049@nixpkgs.nixlore.dev>
References: <322226@nixpkgs.nixlore.dev> <322226.patch.478f276fa049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322226#discussion_r1703232311
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quick-webapps/package.nix b/pkgs/by-name/qu/quick-webapps/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      "smithay-clipboard-0.8.0" = "sha256-MqzynFCZvzVg9/Ry/zrbH5R6//erlZV+nmQ2St63Wnc=";
> +      "softbuffer-0.4.1" = "sha256-a0bUFz6O8CWRweNt/OxTvflnPYwO5nm6vsyc/WcXyNg=";
> +      "taffy-0.3.11" = "sha256-SCx9GEIJjWdoNVyq+RZAGn0N71qraKZxf9ZWhvyzLaI=";
> +      "winit-0.29.10" = "sha256-ScTII2AzK3SC8MVeASZ9jhVWsEaGrSQ2BnApTxgfxK4=";
> +    };
> +  };
> +
> +  # COSMIC applications now uses vergen for the About page

```suggestion
  # COSMIC applications now use vergen for the About page
```
