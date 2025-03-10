From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtrawldb: init at 0.1-3
Date: Mon, 10 Mar 2025 16:21:34 +0000
Message-ID: <388642.rc1987629023@nixpkgs.nixlore.dev>
In-Reply-To: <388642.patch.f14ed29c3250@nixpkgs.nixlore.dev>
References: <388642@nixpkgs.nixlore.dev> <388642.patch.f14ed29c3250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388642#discussion_r1987629023
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtrawldb/package.nix b/pkgs/by-name/li/libtrawldb/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "libtrawldb";
> +  version = "0.1-3";
> +
> +  src = fetchFromGitHub {
> +    owner = "regolith-linux";
> +    repo = "libtrawldb";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
