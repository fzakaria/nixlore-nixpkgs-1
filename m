From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codipack: init at 2.3.1
Date: Sat, 08 Mar 2025 13:42:09 +0000
Message-ID: <388206.rc1986083755@nixpkgs.nixlore.dev>
In-Reply-To: <388206.patch.f095c411d7be@nixpkgs.nixlore.dev>
References: <388206@nixpkgs.nixlore.dev> <388206.patch.f095c411d7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388206#discussion_r1986083755
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codipack/package.nix b/pkgs/by-name/co/codipack/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  meta = with lib; {
> +    description = " Fast gradient evaluation in C++ based on Expression Templates";

```suggestion
    description = "Fast gradient evaluation in C++ based on Expression Templates";
```
