From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pbrt-v4: init at 0-unstable-2026-10-30
Date: Sat, 26 Jul 2025 02:24:22 +0000
Message-ID: <421292.rc2232369413@nixpkgs.nixlore.dev>
In-Reply-To: <421292.patch.2c42774545ad@nixpkgs.nixlore.dev>
References: <421292@nixpkgs.nixlore.dev> <421292.patch.2c42774545ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421292#discussion_r2232369413
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pb/pbrt-v3/package.nix b/pkgs/by-name/pb/pbrt-v3/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  nativeBuildInputs = [
> +    flex
> +    bison
> +    cmake
> +  ];
> +  buildInputs = [ zlib ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
