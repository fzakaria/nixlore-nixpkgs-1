From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcini: init at 2.1.1
Date: Fri, 21 Feb 2025 00:39:34 +0000
Message-ID: <377989.rc1964562798@nixpkgs.nixlore.dev>
In-Reply-To: <377989.patch.6fb7a0ee4f7f@nixpkgs.nixlore.dev>
References: <377989@nixpkgs.nixlore.dev> <377989.patch.6fb7a0ee4f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377989#discussion_r1964562798
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcini/package.nix b/pkgs/by-name/li/libcini/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  pname = "libcini";
> +  version = "2.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "wegank";
> +    repo = "libcini";
> +    rev = "v${version}";
> +    sha256 = "sha256-9WY77xSeH5kdeTU8MdintHVgFk8hGRW4jQ5knCCLy4o=";

```suggestion
    tag = "v${version}";
    hash = "sha256-9WY77xSeH5kdeTU8MdintHVgFk8hGRW4jQ5knCCLy4o=";
```
