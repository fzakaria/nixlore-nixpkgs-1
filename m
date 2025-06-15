From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce sessionizer
Date: Sun, 15 Jun 2025 16:09:13 +0000
Message-ID: <417003.rc2148396838@nixpkgs.nixlore.dev>
In-Reply-To: <417003.patch.9e44043ede1e@nixpkgs.nixlore.dev>
References: <417003@nixpkgs.nixlore.dev> <417003.patch.9e44043ede1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417003#discussion_r2148396838
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sessionizer/package.nix b/pkgs/by-name/se/sessionizer/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "sessionizer";
> +  version = "0.1.4";
> +
> +  src = pkgs.fetchFromGitHub {
> +    owner = "salfel";
> +    repo = "sessionizer";
> +    rev = "v0.1.4";
> +    sha256 = "sha256-JZaJPxUEkUcNKB5EvoBuoMpiSZuB+q3hyl+tYjcI/ag=";

```suggestion
    hash = "sha256-JZaJPxUEkUcNKB5EvoBuoMpiSZuB+q3hyl+tYjcI/ag=";
```
