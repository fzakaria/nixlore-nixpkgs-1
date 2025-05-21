From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.yajl-tcl: init at 1.8.1
Date: Wed, 21 May 2025 16:35:37 +0000
Message-ID: <409398.rc2100731683@nixpkgs.nixlore.dev>
In-Reply-To: <409398.patch.e64a089ac882@nixpkgs.nixlore.dev>
References: <409398@nixpkgs.nixlore.dev> <409398.patch.e64a089ac882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409398#discussion_r2100731683
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix b/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [
> +    yajl
> +  ];
> +
> +  meta = {
> +    description = "Tcl bindings for Yet Another JSON Library";
> +    homepage = "https://github.com/flightaware/yajl-tcl";
> +    changelog = "https://github.com/flightaware/yajl-tcl/blob/${src.rev}/ChangeLog";

```suggestion
    changelog = "https://github.com/flightaware/yajl-tcl/blob/${src.tag}/ChangeLog";
```
