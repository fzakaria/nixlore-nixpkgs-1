From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeshow: init at 1.2.1
Date: Tue, 06 Aug 2024 10:23:07 +0000
Message-ID: <332658.rc1705292727@nixpkgs.nixlore.dev>
In-Reply-To: <332658.patch.220f0db432b6@nixpkgs.nixlore.dev>
References: <332658@nixpkgs.nixlore.dev> <332658.patch.220f0db432b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332658#discussion_r1705292727
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freeshow/package.nix b/pkgs/by-name/fr/freeshow/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      version
> +      src
> +      meta
> +      ;
> +
> +    sourceRoot = ".";
> +
> +    nativeBuildInputs = with pkgs; [ undmg ];

```suggestion
    nativeBuildInputs = [ undmg ];
```
We don't use `pkgs` in Nixpkgs. See https://github.com/NixOS/nixpkgs/pull/332658#discussion_r1705293969
