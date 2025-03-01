From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jinjax: init at 0.48
Date: Sat, 01 Mar 2025 20:22:22 +0000
Message-ID: <384432.rc1976485743@nixpkgs.nixlore.dev>
In-Reply-To: <384432.rc1976485005@nixpkgs.nixlore.dev>
References: <384432@nixpkgs.nixlore.dev> <384432.rc1976485005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384432#discussion_r1976485743
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinjax/default.nix b/pkgs/development/python-modules/jinjax/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  dependencies = [
> +    jinja2
> +    markupsafe
> +  ];
> +
> +  pythonImportsCheck = [ "jinjax" ];
> +

```
> checking for references to /private/tmp/nix-build-python3.12-jinjax-0.48.drv-0/ in /nix/store/kg71n0zxai7pyna5vzs8w97piq798yfs-python3.12-jinjax-0.48-dist...
       > patching script interpreter paths in /nix/store/kg71n0zxai7pyna5vzs8w97piq798yfs-python3.12-jinjax-0.48-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > versionCheckHook: /nix/store/baif0bgjnj3m1k4jnn2yfgggdwm9b6zm-python3.12-jinjax-0.48/bin/jinjax was not found, or is not an executable
       For full logs, run 'nix log /nix/store/fs0n53z3jgyd30rjs0nz9wsfjy0ap6mv-python3.12-jinjax-0.48.drv'.
```
I don't think `versionCheckHook` applies for a python library, does it?
