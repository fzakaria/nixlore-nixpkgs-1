From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armagetronad.*: 0.2.9.1.1 -> 0.2.9.2.3
Date: Mon, 04 Mar 2024 23:07:02 +0000
Message-ID: <284626.rc1511910228@nixpkgs.nixlore.dev>
In-Reply-To: <284626.patch.f744631376da@nixpkgs.nixlore.dev>
References: <284626@nixpkgs.nixlore.dev> <284626.patch.f744631376da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284626#discussion_r1511910228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/armagetronad/default.nix b/pkgs/games/armagetronad/default.nix
> @@ -28,64 +28,65 @@ let
> [...]
> +    # https://gitlab.com/armagetronad/armagetronad/-/commits/hack-0.2.8-sty+ct+ap/?ref_type=heads
>      "${latestVersionMajor}-sty+ct+ap" =
>        let
> -        rev = "fdfd5fb97083aed45467385b96d50d87669e4023";
> -      in
> -      {
> +        rev = "a5bffe9dda2b43d330433f76f14eb374701f326a";
> +        sha256 = "cNABxfg3MSmbxU/R78QyPOMwXGqJEamaFOPNw5yhDGE=";

```suggestion
        hash = "sha256-cNABxfg3MSmbxU/R78QyPOMwXGqJEamaFOPNw5yhDGE=";
```
please don't strip the prefixes of sri hashes
