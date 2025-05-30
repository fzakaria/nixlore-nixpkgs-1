From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updog: modernize
Date: Fri, 30 May 2025 23:50:03 +0000
Message-ID: <412491.rc2116873553@nixpkgs.nixlore.dev>
In-Reply-To: <412491.patch.d9e4dd24f243@nixpkgs.nixlore.dev>
References: <412491@nixpkgs.nixlore.dev> <412491.patch.d9e4dd24f243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412491#discussion_r2116873553
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/updog/package.nix b/pkgs/by-name/up/updog/package.nix
> @@ -1,35 +1,40 @@
> [...]
> +  nativeCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
>  
> -  meta = with lib; {
> +  # no python tests
> +
> +  meta = {
>      description = "Updog is a replacement for Python's SimpleHTTPServer";

```suggestion
    description = "Replacement for Python's SimpleHTTPServer";
```

The description shouldn't really contain the name of the package.
