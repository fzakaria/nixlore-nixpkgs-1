From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Thu, 07 Mar 2024 11:21:01 +0000
Message-ID: <293058.rc1515994368@nixpkgs.nixlore.dev>
In-Reply-To: <293058.patch.2c1ea03a1432@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.patch.2c1ea03a1432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1515994368
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +let
> +  vendorMonado = monado.overrideAttrs rec {
> +    # Version stated in CMakeList for WiVRn 0.11
> +    version = "57e937383967c7e7b38b5de71297c8f537a2489d";
> +
> +    src = fetchgit {
> +      url = "https://gitlab.freedesktop.org/monado/monado.git";
> +      rev = "${version}";

```suggestion
      rev = version;
```
