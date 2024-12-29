From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crproxy: init module crproxy
Date: Sun, 29 Dec 2024 22:21:23 +0000
Message-ID: <356098.rc1899201122@nixpkgs.nixlore.dev>
In-Reply-To: <356098.patch.b75fcad58fc4@nixpkgs.nixlore.dev>
References: <356098@nixpkgs.nixlore.dev> <356098.patch.b75fcad58fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356098#discussion_r1899201122
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crproxy/package.nix b/pkgs/by-name/cr/crproxy/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "crproxy";
> +    rev = "v${version}";
> +    hash = "sha256-PiM61gVZfrL+F1xPUMefj4UzJk1DipL7d3zkOTt1SUg=";
> +  };
> +
> +  vendorHash = "sha256-htxMoIRTeTiC+/zo2EZNtJjwZPTZ5Gy0KP6qqt62bb4=";
> +
> +  CGO_ENABLED = 0;

```suggestion
  env.CGO_ENABLED = 0;
```
