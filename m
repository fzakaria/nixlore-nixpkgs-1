From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbip-ssh: init at 0-unstable-2024-10-09
Date: Sat, 18 Jan 2025 20:04:39 +0000
Message-ID: <374864.rc1921142961@nixpkgs.nixlore.dev>
In-Reply-To: <374864.patch.2773177fdfa6@nixpkgs.nixlore.dev>
References: <374864@nixpkgs.nixlore.dev> <374864.patch.2773177fdfa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374864#discussion_r1921142961
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usbip-ssh/package.nix b/pkgs/by-name/us/usbip-ssh/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "usbip-ssh";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "turistu";
> +    repo = "usbip-ssh";
> +    rev = "vhub";

```suggestion
    rev = "1b38f2d7854048bf6129ffe992f3c9caa630e377";
```
