From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.climate_group: init at 1.0.7
Date: Wed, 30 Oct 2024 04:44:12 +0000
Message-ID: <352265.rc1821865935@nixpkgs.nixlore.dev>
In-Reply-To: <352265.patch.1568fe94f2e8@nixpkgs.nixlore.dev>
References: <352265@nixpkgs.nixlore.dev> <352265.patch.1568fe94f2e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352265#discussion_r1821865935
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/climate_group/package.nix b/pkgs/servers/home-assistant/custom-components/climate_group/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-f/VQUNzRSxmKGNgijaafQ5NbngUUKmcdkafYC3Ol9qM=";
> +  };
> +
> +  dontBuild = true;
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/bjrnptrsn/climate_group/releases/tag/${version}";
> +    description = "Home Assistant Climate Group";

```suggestion
    description = "Group multiple climate devices to a single entity";
```
seems more descriptive to me
