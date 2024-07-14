From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.alarmo: init at 1.10.4
Date: Sun, 14 Jul 2024 12:01:15 +0000
Message-ID: <326980.rc1677120250@nixpkgs.nixlore.dev>
In-Reply-To: <326980.patch.2d284d65aae7@nixpkgs.nixlore.dev>
References: <326980@nixpkgs.nixlore.dev> <326980.patch.2d284d65aae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326980#discussion_r1677120250
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/alarmo/default.nix b/pkgs/servers/home-assistant/custom-components/alarmo/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-/hNzGPckLHUX0mrBF3ugAXstrOc1mWdati+nRJCwldc=";
> +  };
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/nielsfaber/alarmo/releases/tag/v${version}";
> +    description = "Alarm System for Home Assistant";
> +    homepage = "https://github.com/nielsfaber/alarmo";

```suggestion
    homepage = "https://github.com/nielsfaber/alarmo";
    license = licenses.unfree;
```

Because this project does not expose a license.
