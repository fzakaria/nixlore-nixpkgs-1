From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cornice: fix build and enable tests
Date: Sun, 12 May 2024 05:24:49 +0000
Message-ID: <309941.rc1597554289@nixpkgs.nixlore.dev>
In-Reply-To: <309941.patch.8e5843e7cfdc@nixpkgs.nixlore.dev>
References: <309941@nixpkgs.nixlore.dev> <309941.patch.8e5843e7cfdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309941#discussion_r1597554289
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cornice/default.nix b/pkgs/development/python-modules/cornice/default.nix
> @@ -1,26 +1,47 @@
> [...]
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "sha256-v9G2wqmRp8yxsggrbenjuPGYtqK0oHqwgA4F3wWkU2E=";
> +  src = fetchFromGitHub {
> +    owner = "Cornices";
> +    repo = "cornice";
> +    rev = version;
> +    sha256 = "sha256-jAf8unDPpr/ZAWkb9LhOW4URjwcRnaYVUKmfnYBStTg=";

```suggestion
    hash = "sha256-jAf8unDPpr/ZAWkb9LhOW4URjwcRnaYVUKmfnYBStTg=";
```
