From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] syncat: init at 3.5.0
Date: Wed, 18 Oct 2023 19:53:18 +0000
Message-ID: <261889.rc1364448993@nixpkgs.nixlore.dev>
In-Reply-To: <261889.patch.e3ae3bc2edc1@nixpkgs.nixlore.dev>
References: <261889@nixpkgs.nixlore.dev> <261889.patch.e3ae3bc2edc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261889#discussion_r1364448993
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncat/package.nix b/pkgs/by-name/sy/syncat/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "syncat";
> +  version = "3.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "foxfriends";
> +    repo = "syncat";
> +    rev = version;
> +    sha256 = "sha256-tjl8qdC2MAGA5ap+ZOPoY7fubsFk7YMy3JVR77s6mxk=";

```suggestion
    hash = "sha256-tjl8qdC2MAGA5ap+ZOPoY7fubsFk7YMy3JVR77s6mxk=";
```
