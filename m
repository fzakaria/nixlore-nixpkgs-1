From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdpls: init at unstable-2025-08-06
Date: Thu, 16 Jan 2025 18:58:21 +0000
Message-ID: <374108.rc1919049317@nixpkgs.nixlore.dev>
In-Reply-To: <374108.patch.54ca818f5870@nixpkgs.nixlore.dev>
References: <374108@nixpkgs.nixlore.dev> <374108.patch.54ca818f5870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374108#discussion_r1919049317
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdpls/package.nix b/pkgs/by-name/md/mdpls/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-+fBBeL44Mn5PElP81DE1ZTlox/4kCW+Juhaqng+BKCI=";
> +
> +  meta = {
> +    description = "Markdown preview language server";
> +    homepage = "https://github.com/euclio/mdpls";
> +    license = lib.licenses.unfree;

```suggestion
    license = lib.licenses.unfree; # https://github.com/euclio/mdpls/issues/4
```
