From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krohnkite: init at 0.9.7
Date: Mon, 09 Sep 2024 11:53:03 +0000
Message-ID: <340606.rc1750118275@nixpkgs.nixlore.dev>
In-Reply-To: <340606.patch.5757e527383d@nixpkgs.nixlore.dev>
References: <340606@nixpkgs.nixlore.dev> <340606.patch.5757e527383d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340606#discussion_r1750118275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/krohnkite/default.nix b/pkgs/kde/third-party/krohnkite/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +}:
> +buildNpmPackage rec {
> +  pname = "krohnkite";
> +  version = "0.9.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "anametologin";
> +    repo = pname;

```suggestion
    repo = "krohnkite";
```
