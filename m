From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haiti: init at 3.0.0
Date: Tue, 11 Mar 2025 23:19:44 +0000
Message-ID: <389008.rc1990273722@nixpkgs.nixlore.dev>
In-Reply-To: <389008.patch.109b3ce74fc3@nixpkgs.nixlore.dev>
References: <389008@nixpkgs.nixlore.dev> <389008.patch.109b3ce74fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389008#discussion_r1990273722
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haiti/package.nix b/pkgs/by-name/ha/haiti/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  meta = {
> +    description = "CLI tool to identify hash types";
> +    homepage = "https://github.com/noraj/haiti";

```suggestion
    homepage = "https://github.com/noraj/haiti";
    changelog = "https://github.com/noraj/haiti/releases/tag/v${version}";
```
