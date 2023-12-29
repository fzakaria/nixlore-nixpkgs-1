From: "cameronfyfe" <cameronfyfe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iroh: 0.11 -> 0.12
Date: Fri, 29 Dec 2023 17:46:23 +0000
Message-ID: <276099.rc1438352943@nixpkgs.nixlore.dev>
In-Reply-To: <276099.patch.6832f08db8dd@nixpkgs.nixlore.dev>
References: <276099@nixpkgs.nixlore.dev> <276099.patch.6832f08db8dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276099#discussion_r1438352943
X-GitHub-Login: cameronfyfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/iroh/default.nix b/pkgs/applications/networking/iroh/default.nix
> @@ -7,16 +7,16 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-b3XpKAV/K+69tQmjM1CGzoOTcaQHB6q3gpoSa/YFwak=";
> +    hash = "sha256-a5Yd//ihJe7Li5JySoOops4UbO+978BRnZk/nBy07Aw=";
>    };
>  
> -  cargoHash = "sha256-dnEEque40qi7vuUxY/UDZ5Kz8LTuz0GvYVjTxl8eMvI=";
> +  cargoHash = "sha256-X8SJQLqV9CAkIre04ykyAxSI93PbiTFGO1Pk/vvyMJU=";

```suggestion
  cargoLock = {
    lockFile = "${src}/Cargo.lock";
  };
```
