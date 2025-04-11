From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugreen-leds-cli: init at 0.3
Date: Fri, 11 Apr 2025 20:43:12 +0000
Message-ID: <397944.rc2040274817@nixpkgs.nixlore.dev>
In-Reply-To: <397944.patch.94415470108a@nixpkgs.nixlore.dev>
References: <397944@nixpkgs.nixlore.dev> <397944.patch.94415470108a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397944#discussion_r2040274817
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ug/ugreen-leds-cli/package.nix b/pkgs/by-name/ug/ugreen-leds-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "miskcoo";
> +    repo = "ugreen_leds_controller";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-eSTOUHs4y6n4cacpjQAp4JIfyu40aBJEMsvuCN6RFZc=";
> +  };
> +  sourceRoot = "${finalAttrs.src.name}/cli";
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
