From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scopehal-apps: init at 0-unstable-2024-08-22
Date: Fri, 30 Aug 2024 08:23:09 +0000
Message-ID: <336646.rc1738190247@nixpkgs.nixlore.dev>
In-Reply-To: <336646.patch.05c82673cae3@nixpkgs.nixlore.dev>
References: <336646@nixpkgs.nixlore.dev> <336646.patch.05c82673cae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336646#discussion_r1738190247
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scopehal-apps/package.nix b/pkgs/by-name/sc/scopehal-apps/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "scopehal-apps";
> +  version = "unstable-2024-08-22";
> +
> +  src = fetchFromGitHub {
> +    owner = "ngscopeclient";
> +    repo = "scopehal-apps";
> +    rev = version;

```suggestion
    rev = "e75c0bd1eed4c057bfbbfa6a75a211a88d30c934";
```
else it won't build (`fatal: couldn't find remote ref refs/tags/unstable-2024-08-22`)
