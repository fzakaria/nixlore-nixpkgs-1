From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tldx: init at 1.2.6
Date: Sat, 28 Jun 2025 23:55:25 +0000
Message-ID: <412998.rc2173555960@nixpkgs.nixlore.dev>
In-Reply-To: <412998.patch.df69de18617a@nixpkgs.nixlore.dev>
References: <412998@nixpkgs.nixlore.dev> <412998.patch.df69de18617a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412998#discussion_r2173555960
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tldx/package.nix b/pkgs/by-name/tl/tldx/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +
> +  meta = {
> +    license = lib.licenses.apsl20;

```suggestion
    license = lib.licenses.asl20;
```
