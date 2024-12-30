From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crproxy: init module crproxy
Date: Mon, 30 Dec 2024 13:38:18 +0000
Message-ID: <356098.rc1899550330@nixpkgs.nixlore.dev>
In-Reply-To: <356098.patch.b75fcad58fc4@nixpkgs.nixlore.dev>
References: <356098@nixpkgs.nixlore.dev> <356098.patch.b75fcad58fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356098#discussion_r1899550330
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crproxy/package.nix b/pkgs/by-name/cr/crproxy/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "DaoCloud";
> +    repo = "crproxy";
> +    rev = "v${version}";
> +    hash = "sha256-PiM61gVZfrL+F1xPUMefj4UzJk1DipL7d3zkOTt1SUg=";
> +  };
> +
> +  vendorHash = "sha256-htxMoIRTeTiC+/zo2EZNtJjwZPTZ5Gy0KP6qqt62bb4=";

```suggestion
  version = "0.12.4"; # stable

  src = fetchFromGitHub {
    owner = "DaoCloud";
    repo = "crproxy";
    rev = "v${version}";
    hash = "sha256-jWSp0NzeXQu38fAaZ8eTqVN+uvpn6v5xgoi3N5SCQoc=";
  };

  vendorHash = "sha256-R78GbtTWgizvMz3HE83ZYxAbZBvCTbsuKLvPBCB5sx4=";
```
