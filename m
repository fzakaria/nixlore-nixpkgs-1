From: "mindstorms6" <mindstorms6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.alarmo: init at 1.10.4
Date: Sun, 14 Jul 2024 18:25:54 +0000
Message-ID: <326980.rc1677182986@nixpkgs.nixlore.dev>
In-Reply-To: <326980.rc1677120983@nixpkgs.nixlore.dev>
References: <326980@nixpkgs.nixlore.dev> <326980.rc1677120983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326980#discussion_r1677182986
X-GitHub-Login: mindstorms6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/alarmo/default.nix b/pkgs/servers/home-assistant/custom-components/alarmo/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "nielsfaber";
> +    repo = "alarmo";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-/hNzGPckLHUX0mrBF3ugAXstrOc1mWdati+nRJCwldc=";
> +  };
> +

I did this in the `postInstall` hook - let me know if there's a better way.
