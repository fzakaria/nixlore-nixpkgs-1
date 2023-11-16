From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-overfocus: init at 0.2.3-fix
Date: Thu, 16 Nov 2023 18:42:16 +0000
Message-ID: <267765.rc1396180305@nixpkgs.nixlore.dev>
In-Reply-To: <267765.patch.3598eed0f5c3@nixpkgs.nixlore.dev>
References: <267765@nixpkgs.nixlore.dev> <267765.patch.3598eed0f5c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267765#discussion_r1396180305
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway-overfocus/package.nix b/pkgs/by-name/sw/sway-overfocus/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "korreman";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-KHbYlxgrrZdNKJ7R9iVflbbP1c6qohM/NHBSYuzxEt4=";
> +  };
> +
> +  cargoSha256 = "sha256-zp6PSu8P+ZUhrqi5Vxpe+z9zBaSkdVQBMGNP0FVOviQ=";

```suggestion
  cargoHash = "sha256-zp6PSu8P+ZUhrqi5Vxpe+z9zBaSkdVQBMGNP0FVOviQ=";
```
