From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbfluxd: init at 1.0
Date: Mon, 03 Mar 2025 16:28:28 +0000
Message-ID: <386604.rc1977816895@nixpkgs.nixlore.dev>
In-Reply-To: <386604.patch.8b1f7e96adca@nixpkgs.nixlore.dev>
References: <386604@nixpkgs.nixlore.dev> <386604.patch.8b1f7e96adca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386604#discussion_r1977816895
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usbfluxd/package.nix b/pkgs/by-name/us/usbfluxd/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "usbfluxd";
> +  version = "v1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "corellium";
> +    repo = "usbfluxd";
> +    rev = "v1.0";

Here you can use `tag` instead
```suggestion
    tag = "v1.0";
```
