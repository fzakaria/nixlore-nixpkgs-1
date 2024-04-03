From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncyomi: init at 0.3.8
Date: Wed, 03 Apr 2024 06:34:15 +0000
Message-ID: <301155.rc1548991306@nixpkgs.nixlore.dev>
In-Reply-To: <301155.patch.8495135925ef@nixpkgs.nixlore.dev>
References: <301155@nixpkgs.nixlore.dev> <301155.patch.8495135925ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301155#discussion_r1548991306
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    nativeBuildInputs = [
> +      jq
> +      moreutils
> +      nodePackages.pnpm
> +      cacert
> +    ];
> +
> +    installPhase = ''

```suggestion
    installPhase = ''
       runHook preInstall
```
