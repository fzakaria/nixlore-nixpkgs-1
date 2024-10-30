From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.climate_group: init at 1.0.7
Date: Wed, 30 Oct 2024 15:22:43 +0000
Message-ID: <352265.rc1822864446@nixpkgs.nixlore.dev>
In-Reply-To: <352265.rc1821865678@nixpkgs.nixlore.dev>
References: <352265@nixpkgs.nixlore.dev> <352265.rc1821865678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352265#discussion_r1822864446
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/climate_group/package.nix b/pkgs/servers/home-assistant/custom-components/climate_group/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-f/VQUNzRSxmKGNgijaafQ5NbngUUKmcdkafYC3Ol9qM=";
> +  };
> +
> +  dontBuild = true;
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/bjrnptrsn/climate_group/releases/tag/${version}";

They have the same content, but the releases seemed more standard
- https://github.com/bjrnptrsn/climate_group/releases/tag/1.0.7
- https://github.com/bjrnptrsn/climate_group#107
