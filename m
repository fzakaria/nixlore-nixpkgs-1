From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poezio: 0.13.1 -> 0.14; add missing dependencies
Date: Sat, 08 Jun 2024 12:23:12 +0000
Message-ID: <316582.rc1632035538@nixpkgs.nixlore.dev>
In-Reply-To: <316582.patch.ab44644f6d29@nixpkgs.nixlore.dev>
References: <316582@nixpkgs.nixlore.dev> <316582.patch.ab44644f6d29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316582#discussion_r1632035538
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/poezio/default.nix b/pkgs/applications/networking/instant-messengers/poezio/default.nix
> @@ -1,27 +1,28 @@
> [...]
> +    repo = "poezio";
> +    rev = "v${version}";
> +    hash = "sha256-sk+8r+a0CcoB0RidqnE7hJUgt/xvN/MCJMkxiquvdJc=";
>    };
>  
> -  nativeBuildInputs = [
> +  build-system = [
>      pkg-config

I think pkg-config should stay in nativeBuildInputs but not sure
