From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth-bestsource: init at R6
Date: Sat, 03 Aug 2024 00:14:54 +0000
Message-ID: <331874.rc1702415193@nixpkgs.nixlore.dev>
In-Reply-To: <331874.r2216554366@nixpkgs.nixlore.dev>
References: <331874@nixpkgs.nixlore.dev> <331874.r2216554366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331874#discussion_r1702415193
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vapoursynth-bestsource/default.nix b/pkgs/development/libraries/vapoursynth-bestsource/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    "dev"
> +  ];
> +
> +  src = fetchFromGitHub {
> +    fetchSubmodules = true;
> +    owner = "vapoursynth";
> +    repo = "bestsource";
> +    rev = version;

```suggestion
    rev = "refs/tags/${finalAttrs.version}";
```
