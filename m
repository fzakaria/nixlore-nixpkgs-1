From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sig: init at 0.1.3
Date: Tue, 03 Sep 2024 11:54:52 +0000
Message-ID: <336927.rc1741925978@nixpkgs.nixlore.dev>
In-Reply-To: <336927.patch.46e1ee990c97@nixpkgs.nixlore.dev>
References: <336927@nixpkgs.nixlore.dev> <336927.patch.46e1ee990c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336927#discussion_r1741925978
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sig/package.nix b/pkgs/by-name/si/sig/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "sig";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "ynqa";
> +    repo = pname;

```suggestion
    repo = "sig";
```
