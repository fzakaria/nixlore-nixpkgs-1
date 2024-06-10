From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] application-title-bar: init at 0.6.2
Date: Mon, 10 Jun 2024 14:11:29 +0000
Message-ID: <318103.rc1633324068@nixpkgs.nixlore.dev>
In-Reply-To: <318103.patch.28924ee1014b@nixpkgs.nixlore.dev>
References: <318103@nixpkgs.nixlore.dev> <318103.patch.28924ee1014b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318103#discussion_r1633324068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/application-title-bar/package.nix b/pkgs/by-name/ap/application-title-bar/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "application-title-bar";
> +  version = "0.6.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "antroids";
> +    repo = pname;

```suggestion
    repo = "application-title-bar";
```
