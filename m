From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraftia: init at 1.0
Date: Wed, 18 Oct 2023 14:26:29 +0000
Message-ID: <261705.rc1363987232@nixpkgs.nixlore.dev>
In-Reply-To: <261705@nixpkgs.nixlore.dev>
References: <261705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261705#discussion_r1363987232
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/minecraftia/default.nix b/pkgs/data/fonts/minecraftia/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "minecraftia";
> +  version = "1.0";
> +
> +  src = fetchzip {
> +    url = "https://fontlibrary.org/assets/downloads/minecraftia/71962a7e3d4a70435c030466a12f1d63/minecraftia.zip";
> +    sha256 = "sha256-AZFSts0GpBttbhl1LHMORiqqc9o7ZWhh5hbjhSnxAlA=";

```suggestion
    hash = "sha256-AZFSts0GpBttbhl1LHMORiqqc9o7ZWhh5hbjhSnxAlA=";
```
