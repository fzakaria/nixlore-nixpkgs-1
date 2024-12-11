From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.5.7 -> 0.6.0
Date: Wed, 11 Dec 2024 07:23:51 +0000
Message-ID: <363956.rc1879478486@nixpkgs.nixlore.dev>
In-Reply-To: <363956.patch.9fbce356852a@nixpkgs.nixlore.dev>
References: <363956@nixpkgs.nixlore.dev> <363956.patch.9fbce356852a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363956#discussion_r1879478486
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dioxus-cli/package.nix b/pkgs/by-name/di/dioxus-cli/package.nix
> @@ -1,42 +1,49 @@
> [...]
>      inherit pname version;
> -    hash = "sha256-/LeMh5WX4dvkveu5w6qBQLbtoi5yUW6iad0YatA/tMQ=";
> +    hash = "sha256-0Kg2/+S8EuMYZQaK4Ao+mbS7K48VhVWjPL+LnoVJMSw=";
>    };
>  
> -  cargoHash = "sha256-D6y2NiFqSf0u6icSKCRZK7ycR+GswOX627M7PEy/D6U=";
> +  cargoHash = "sha256-RMo6q/GSAV1bCMWtR+wu9xGKCgz/Ie6t/8oirBly/LQ=";
> +  cargoBuildFeatures = [ "optimizations" ];

This should be `buildFeatures`.
