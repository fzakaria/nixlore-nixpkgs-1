From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bold: init at 0.1.0
Date: Fri, 07 Feb 2025 10:07:54 +0000
Message-ID: <373289.rc1946283990@nixpkgs.nixlore.dev>
In-Reply-To: <373289.patch.58caa683ded9@nixpkgs.nixlore.dev>
References: <373289@nixpkgs.nixlore.dev> <373289.patch.58caa683ded9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373289#discussion_r1946283990
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bold/package.nix b/pkgs/by-name/bo/bold/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [
> +    zig_0_13.hook
> +  ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = [ "-v" ];
> +

```suggestion

  passthru = {
    updateScript = gitUpdater { rev-prefix = "v"; };
  };

```
