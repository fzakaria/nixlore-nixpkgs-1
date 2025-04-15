From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beatprints: init at 1.1.4
Date: Tue, 15 Apr 2025 18:23:56 +0000
Message-ID: <373546.rc2045219196@nixpkgs.nixlore.dev>
In-Reply-To: <373546.patch.c6700eedca55@nixpkgs.nixlore.dev>
References: <373546@nixpkgs.nixlore.dev> <373546.patch.c6700eedca55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373546#discussion_r2045219196
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beatprints/package.nix b/pkgs/by-name/be/beatprints/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  build-system = with python3Packages; [
> +    poetry-core
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "Pillow"

```suggestion
    "Pillow"
    "rich"
```
On staging we have v14
```
Checking runtime dependencies for beatprints-1.1.4-py3-none-any.whl
  - rich<14.0.0,>=13.9.4 not satisfied by version 14.0.0
```
