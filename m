From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Fri, 05 Jan 2024 12:54:12 +0000
Message-ID: <278498.rc1442836723@nixpkgs.nixlore.dev>
In-Reply-To: <278498.patch.c1a4483d012d@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev> <278498.patch.c1a4483d012d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#discussion_r1442836723
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/bytecode-viewer/package.nix b/pkgs/by-name/by/bytecode-viewer/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    repo = "bytecode-viewer";
> +    rev = "v${version}";
> +    hash = "sha256-opAUmkEcWPOrcxAL+I1rBQXwHmvzbu0+InTnsg9r+z8=";
> +  };
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = pname;

```suggestion
      name = "bytecode-viewer";
```

https://github.com/NixOS/nixpkgs/issues/277994
