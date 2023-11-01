From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotbot: init at 1.20.1
Date: Wed, 01 Nov 2023 08:50:34 +0000
Message-ID: <264729.rc1378534611@nixpkgs.nixlore.dev>
In-Reply-To: <264729.r1707790045@nixpkgs.nixlore.dev>
References: <264729@nixpkgs.nixlore.dev> <264729.r1707790045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264729#discussion_r1378534611
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dotbot/default.nix b/pkgs/development/python-modules/dotbot/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    owner = "anishathalye";
> +    repo = "dotbot";
> +    rev = "v${version}";
> +    sha256 = "sha256-Gy+LVGG/BAqXoM6GDuKBkGKxxAkmoYtBRA33y/ihdRE=";
> +  };
> +
> +  preCheck = ''
> +    patchShebangs bin/dotbot

```suggestion
    export PATH=$out/bin:$PATH
```
Can we use this? This is because we want to check the installed one.
