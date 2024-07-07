From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bbolt: init at 1.3.8
Date: Sun, 07 Jul 2024 07:42:42 +0000
Message-ID: <288326.rc1667629943@nixpkgs.nixlore.dev>
In-Reply-To: <288326.patch.e0138931b959@nixpkgs.nixlore.dev>
References: <288326@nixpkgs.nixlore.dev> <288326.patch.e0138931b959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288326#discussion_r1667629943
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bb/bbolt/package.nix b/pkgs/by-name/bb/bbolt/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  pname = "bbolt";
> +  version = "1.3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "etcd-io";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-PMJaBSaviPv/ZdUkgqMRfGTOwkR7OZwJ+fecxsqFTyc=";

```suggestion
    hash = "sha256-PMJaBSaviPv/ZdUkgqMRfGTOwkR7OZwJ+fecxsqFTyc=";
```
