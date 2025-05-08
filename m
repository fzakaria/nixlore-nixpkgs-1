From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencloud-desktop-shell-integration-dolphin: init at 1.0
Date: Thu, 08 May 2025 02:16:36 +0000
Message-ID: <404890.rc2078777609@nixpkgs.nixlore.dev>
In-Reply-To: <404890.patch.2fb3885d5623@nixpkgs.nixlore.dev>
References: <404890@nixpkgs.nixlore.dev> <404890.patch.2fb3885d5623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404890#discussion_r2078777609
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud-desktop-shell-integration-resources/package.nix b/pkgs/by-name/op/opencloud-desktop-shell-integration-resources/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "opencloud-desktop-shell-integration-resources";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "opencloud-eu";
> +    repo = "desktop-shell-integration-resources";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
