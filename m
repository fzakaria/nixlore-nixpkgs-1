From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Sat, 03 Aug 2024 17:28:15 +0000
Message-ID: <264454.rc1702850742@nixpkgs.nixlore.dev>
In-Reply-To: <264454.patch.614c4028226b@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev> <264454.patch.614c4028226b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#discussion_r1702850742
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      "-X ${BUILD_PATH}.buildHost=hydra"
> +      "-X ${BUILD_PATH}.buildDate=01.08.2024"
> +      "-X ${BUILD_PATH}.buildSource=${src.gitRepoUrl}"
> +    ];
> +
> +  src = fetchFromGitHub {
> +    owner = "safing";
> +    repo = pname;

- #277994

```suggestion
    repo = "portmaster";
```
