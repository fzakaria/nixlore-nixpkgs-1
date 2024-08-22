From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafill: init at 2.1.0; libzeep, date, mrc: init
Date: Thu, 22 Aug 2024 09:39:09 +0000
Message-ID: <328849.rc1726716201@nixpkgs.nixlore.dev>
In-Reply-To: <328849.patch.d2affad8b9f8@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev> <328849.patch.d2affad8b9f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849#discussion_r1726716201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mrc/package.nix b/pkgs/by-name/mr/mrc/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mhekkel";
> +    repo = "mrc";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-8uYoQ7VF9mUSYVXcpmmwAn0PAEn1+Es2k7h7Hlg6+Y4=";
> +  };
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
