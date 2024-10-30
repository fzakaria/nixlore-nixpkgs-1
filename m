From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opentelemetry-collector-builder: 0.101.0 -> 0.112.0
Date: Wed, 30 Oct 2024 21:58:11 +0000
Message-ID: <350795.rc1823463956@nixpkgs.nixlore.dev>
In-Reply-To: <350795.patch.8f42f107da4b@nixpkgs.nixlore.dev>
References: <350795@nixpkgs.nixlore.dev> <350795.patch.8f42f107da4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350795#discussion_r1823463956
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentelemetry-collector-builder/package.nix b/pkgs/by-name/op/opentelemetry-collector-builder/package.nix
> @@ -5,13 +5,13 @@
> [...]
> +  version = "0.112.0";
>  
>    src = fetchFromGitHub {
>      owner = "open-telemetry";
>      repo = "opentelemetry-collector";
>      rev = "cmd/builder/v${version}";
> -    hash = "sha256-Ucp00OjyPtHA6so/NOzTLtPSuhXwz6A2708w2WIZb/E=";
> +    sha256 = "sha256-Ucp00OjyPtHA6so/NOzTLtPSuhXwz6A2708w2WIZb/E=";

```suggestion
    hash = "sha256-0eL9J+PrURiNkL6CzUIlcvjyZor8iS9vKX8j0srLlZ8=";
```
