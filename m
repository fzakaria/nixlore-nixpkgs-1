From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emulationstation-de: init at 2.2.1
Date: Fri, 24 Nov 2023 16:17:27 +0000
Message-ID: <269223.rc1404505661@nixpkgs.nixlore.dev>
In-Reply-To: <269223.r1748187063@nixpkgs.nixlore.dev>
References: <269223@nixpkgs.nixlore.dev> <269223.r1748187063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269223#discussion_r1404505661
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/emulationstation-de/default.nix b/pkgs/applications/emulators/emulationstation-de/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "emulationstation-de";
> +  version = "2.2.1";
> +
> +  src = fetchzip {
> +    url = "https://gitlab.com/es-de/emulationstation-de/-/archive/v2.2.1/emulationstation-de-v2.2.1.tar.gz";
> +    sha256 = "sha256:1kp9p3fndnx4mapgfvy742zwisyf0y5k57xkqkis0kxyibx0z8i6";

```suggestion
    hash = "sha256:1kp9p3fndnx4mapgfvy742zwisyf0y5k57xkqkis0kxyibx0z8i6";
```
