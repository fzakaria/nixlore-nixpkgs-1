From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.listparser: init at 0.20
Date: Tue, 25 Jun 2024 09:04:08 +0000
Message-ID: <322192.rc1652313077@nixpkgs.nixlore.dev>
In-Reply-To: <322192.patch.7fe5b6c0a7a9@nixpkgs.nixlore.dev>
References: <322192@nixpkgs.nixlore.dev> <322192.patch.7fe5b6c0a7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322192#discussion_r1652313077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/listparser/default.nix b/pkgs/development/python-modules/listparser/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-eg9TrjDgvHsYt/0JQ7MK/uGc3KK3uGr3jRxzG0FlySg=";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +    pypaBuildHook
> +    pypaInstallHook

```suggestion
```
