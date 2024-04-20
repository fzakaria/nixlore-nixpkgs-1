From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] adbtuifm: init at 0.5.8
Date: Sat, 20 Apr 2024 11:17:30 +0000
Message-ID: <305495.rc1573251278@nixpkgs.nixlore.dev>
In-Reply-To: <305495.patch.9e5f017ecc2c@nixpkgs.nixlore.dev>
References: <305495@nixpkgs.nixlore.dev> <305495.patch.9e5f017ecc2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305495#discussion_r1573251278
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adbtuifm/package.nix b/pkgs/by-name/ad/adbtuifm/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  android-tools,
> +  lib,
> +}:
> +buildGoModule rec {
> +  pname = "adbtuifm";
> +  version = "v0.5.8";

```suggestion
  version = "0.5.8";
```

The version must start with a digit

https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming
