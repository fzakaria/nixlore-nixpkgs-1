From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsocks: init at 1.0.4
Date: Mon, 18 Mar 2024 14:18:07 +0000
Message-ID: <296852.rc1528654810@nixpkgs.nixlore.dev>
In-Reply-To: <296852.patch.4d16584c4140@nixpkgs.nixlore.dev>
References: <296852@nixpkgs.nixlore.dev> <296852.patch.4d16584c4140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296852#discussion_r1528654810
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsocks/package.nix b/pkgs/by-name/mi/microsocks/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "microsocks";
> +  version = "1.0.4";
> +  src = fetchFromGitHub {
> +    owner = "rofl0r";
> +    repo = "microsocks";
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    sha256 = "sha256-cB2XMWjoZ1zLAmAfl/nqjdOyBDKZ+xtlEmqsZxjnFn0=";

It's preferred to write `hash` when specifying the hash value.

```suggestion
    hash = "sha256-cB2XMWjoZ1zLAmAfl/nqjdOyBDKZ+xtlEmqsZxjnFn0=";
```
