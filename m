From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] overskride: 0.6.1 -> 0.6.2
Date: Sat, 29 Mar 2025 12:37:51 +0000
Message-ID: <393766.rc2019788843@nixpkgs.nixlore.dev>
In-Reply-To: <393766.patch.4fa835e958b7@nixpkgs.nixlore.dev>
References: <393766@nixpkgs.nixlore.dev> <393766.patch.4fa835e958b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393766#discussion_r2019788843
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overskride/package.nix b/pkgs/by-name/ov/overskride/package.nix
> @@ -19,21 +19,19 @@
> [...]
>    inherit version;
>  
>    src = fetchFromGitHub {
> -    inherit owner;
> -    repo = name;
> +    owner = "kaii-lb";
> +    repo = "overskride";
>      rev = "v${version}";

nit:
```suggestion
    tag = "v${version}";
```
