From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatsu: 0.3.0 -> 0.3.2
Date: Sat, 04 Jan 2025 13:52:22 +0000
Message-ID: <370567.rc1903102822@nixpkgs.nixlore.dev>
In-Reply-To: <370567.patch.9bf1108bad5b@nixpkgs.nixlore.dev>
References: <370567@nixpkgs.nixlore.dev> <370567.patch.9bf1108bad5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370567#discussion_r1903102822
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatsu/package.nix b/pkgs/by-name/ha/hatsu/package.nix
> @@ -1,26 +1,23 @@
> [...]
>      repo = "hatsu";
>      tag = "v${version}";
> -    hash = "sha256-K+8X/bNPdjxBSJdlFIXUUOXlTq7Cgol3fFToj5KzbeE=";
> +    hash = "sha256-lIuaG7xfBQ1r3SkgSsXj1Ph9apxwP3oI42uunMh+ijU=";
>    };
>  
> -  cargoHash = "sha256-+fNFy3WnQKtDjpNU3veoR2JrBNHj6/Wz2MQP38SR23I=";
> +  cargoHash = "sha256-0pZ7g0HxceIYlflxeGnAs+SFSaSVNySbZxwK/ihRIAg=";

```suggestion

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;


```
May I suggest to add `versionCheckHook` in the meantime ?
