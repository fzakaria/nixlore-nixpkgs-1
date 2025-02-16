From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clashtui: init at 0.2.3
Date: Sun, 16 Feb 2025 18:17:55 +0000
Message-ID: <382445.rc1957383894@nixpkgs.nixlore.dev>
In-Reply-To: <382445.patch.3153339a75d3@nixpkgs.nixlore.dev>
References: <382445@nixpkgs.nixlore.dev> <382445.patch.3153339a75d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382445#discussion_r1957383894
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clashtui/package.nix b/pkgs/by-name/cl/clashtui/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  doInstallCheck = true;
> +
> +  versionCheckProgramArg = "--version";
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +

```suggestion
passthru.updateScript = nix-update-script { };
```
