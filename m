From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apprun-cli: init at 0.0.2
Date: Fri, 14 Feb 2025 22:47:33 +0000
Message-ID: <382012.rc1956799477@nixpkgs.nixlore.dev>
In-Reply-To: <382012.patch.f36ffa86463a@nixpkgs.nixlore.dev>
References: <382012@nixpkgs.nixlore.dev> <382012.patch.f36ffa86463a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382012#discussion_r1956799477
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apprun-cli/package.nix b/pkgs/by-name/ap/apprun-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  vendorHash = "sha256-pz97Eihc/6b2J+JuEZJQoqBkKtf1J5XbSFMQa1CJrRo=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +

```suggestion
passthru.updateScript = nix-update-script { };
```
