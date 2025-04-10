From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix: 1.7.7 -> 1.7.8
Date: Thu, 10 Apr 2025 10:04:46 +0000
Message-ID: <397634.rc2036994696@nixpkgs.nixlore.dev>
In-Reply-To: <397634.patch.50de18100366@nixpkgs.nixlore.dev>
References: <397634@nixpkgs.nixlore.dev> <397634.patch.50de18100366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397634#discussion_r2036994696
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -549,24 +549,24 @@ self: super:
> [...]
> -    version = "1.7.7";
> +    version = "1.7.8";
>      src = pkgs.fetchFromGitHub {
>        owner = "cachix";
>        repo = "cachix";
> -      rev = "v1.7.7";
> -      hash = "sha256-D0gP8srrX0qj+wNYNPdtVJsQuFzIng3q43thnHXQ/es=";
> +      rev = "v1.7.8";

```suggestion
      tag = "v1.7.8";
```

https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub
