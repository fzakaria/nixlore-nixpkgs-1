From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-plane: init at 0.1.0-beta.5
Date: Thu, 01 Feb 2024 17:50:34 +0000
Message-ID: <284804.rc1474874229@nixpkgs.nixlore.dev>
In-Reply-To: <284804@nixpkgs.nixlore.dev>
References: <284804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284804#discussion_r1474874229
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paper-plane/rlottie.nix b/pkgs/by-name/pa/paper-plane/rlottie.nix
> @@ -0,0 +1,33 @@
> [...]
> +, meson
> +, ninja
> +, pkg-config
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rlottie-paperplane";
> +  version = "unstable-2022-09-14";

```suggestion
  version = "0-unstable-2022-09-14";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
