From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.pyliblo: switch to pyliblo3 fork
Date: Sun, 22 Jun 2025 08:29:58 +0000
Message-ID: <418925.rc2160264029@nixpkgs.nixlore.dev>
In-Reply-To: <418925.patch.2f7be1c414cb@nixpkgs.nixlore.dev>
References: <418925@nixpkgs.nixlore.dev> <418925.patch.2f7be1c414cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418925#discussion_r2160264029
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyliblo3/default.nix b/pkgs/development/python-modules/pyliblo3/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "pyliblo3";
> +  version = "0.16.3";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "gesellkammer";
> +    repo = "pyliblo3";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
