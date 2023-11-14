From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texturepacker: init at 7.1.0
Date: Tue, 14 Nov 2023 11:34:44 +0000
Message-ID: <266915.rc1392449893@nixpkgs.nixlore.dev>
In-Reply-To: <266915.patch.eb4f8daaabdd@nixpkgs.nixlore.dev>
References: <266915@nixpkgs.nixlore.dev> <266915.patch.eb4f8daaabdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266915#discussion_r1392449893
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/texturepacker/default.nix b/pkgs/applications/graphics/texturepacker/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  buildInputs = [
> +    qtbase
> +    qtdeclarative
> +    qtsvg
> +  ];
> +
> +  installPhase = ''
> +    ls -la usr

```suggestion
```
