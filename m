From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aliza: init at 1.9.7
Date: Mon, 05 Feb 2024 17:20:34 +0000
Message-ID: <285657.rc1478608166@nixpkgs.nixlore.dev>
In-Reply-To: <285657.patch.8ac146b3c55f@nixpkgs.nixlore.dev>
References: <285657@nixpkgs.nixlore.dev> <285657.patch.8ac146b3c55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285657#discussion_r1478608166
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/aliza/default.nix b/pkgs/applications/science/medicine/aliza/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    itk
> +    cmake
> +    qtbase
> +  ];
> +

```suggestion

  strictDeps = true;

```
