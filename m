From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.cync_lights: init at 1.0.1
Date: Fri, 23 Aug 2024 20:42:15 +0000
Message-ID: <336816.rc1729495096@nixpkgs.nixlore.dev>
In-Reply-To: <336816.patch.68e88d98c194@nixpkgs.nixlore.dev>
References: <336816@nixpkgs.nixlore.dev> <336816.patch.68e88d98c194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336816#discussion_r1729495096
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/cync_lights/default.nix b/pkgs/servers/home-assistant/custom-components/cync_lights/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "f4923bf2ab343a679a78495f66289ab9961f43ba";
> +    hash = "sha256-MLMHpPhcICzQQ6nT9joViwhsp+x9E0kwVrlEmV8XJ0s=";
> +  };
> +
> +  dependencies = [ ];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/nikshriv/cync_lights/commits/main/";

```suggestion
```

That's not a changelog.
