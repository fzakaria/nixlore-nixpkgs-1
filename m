From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerospace: init at 0.14.2-Beta
Date: Thu, 26 Sep 2024 01:32:50 +0000
Message-ID: <344015.rc1776176856@nixpkgs.nixlore.dev>
In-Reply-To: <344015.patch.581c9cc80daf@nixpkgs.nixlore.dev>
References: <344015@nixpkgs.nixlore.dev> <344015.patch.581c9cc80daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344015#discussion_r1776176856
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    owner = "nikitabobko";
> +    repo = "aerospace";
> +    rev = "v${version}";
> +    hash = "sha256-fMsw4Oos7ddcvr/agAN3KZMJ8o8N9UTIqipR+qF8jAk=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/Applications

```suggestion
    runHook preInstall
    mkdir -p $out/Applications
```
