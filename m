From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graplang: init at 1.46
Date: Wed, 10 Jan 2024 18:39:54 +0000
Message-ID: <272864.rc1447783614@nixpkgs.nixlore.dev>
In-Reply-To: <272864.patch.0f67ac5c4fd7@nixpkgs.nixlore.dev>
References: <272864@nixpkgs.nixlore.dev> <272864.patch.0f67ac5c4fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272864#discussion_r1447783614
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graplang/package.nix b/pkgs/by-name/gr/graplang/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +, fetchurl
> +, flex
> +, bison
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "graplang";
> +  version = "1.46";

```suggestion
  version = "1.46";
  
  outputs = [ "out" "man" ];
```
