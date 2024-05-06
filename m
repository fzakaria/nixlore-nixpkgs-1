From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ada-url: init at 2.7.7
Date: Mon, 06 May 2024 10:26:04 +0000
Message-ID: <297294.rc1590814702@nixpkgs.nixlore.dev>
In-Reply-To: <297294.patch.9e0fe5df005b@nixpkgs.nixlore.dev>
References: <297294@nixpkgs.nixlore.dev> <297294.patch.9e0fe5df005b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297294#discussion_r1590814702
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/ada-url/package.nix b/pkgs/by-name/ad/ada-url/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    repo = "benchmark";
> +    rev = "v1.6.0";
> +    hash = "sha256-EAJk3JhLdkuGKRMtspTLejck8doWPd7Z0Lv/Mvf3KFY=";
> +  };
> +  pname = "ada";
> +  version = "2.7.7";
> +in
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation {
```
