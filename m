From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lipo-go: init at 0.9.3
Date: Sun, 05 Jan 2025 11:23:36 +0000
Message-ID: <368367.rc1903249682@nixpkgs.nixlore.dev>
In-Reply-To: <368367.patch.b0e9942d0947@nixpkgs.nixlore.dev>
References: <368367@nixpkgs.nixlore.dev> <368367.patch.b0e9942d0947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368367#discussion_r1903249682
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lipo-go/package.nix b/pkgs/by-name/li/lipo-go/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = "${placeholder "out"}/bin/lipo";
> +  versionCheckProgramArg = [ "-version" ];
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "Designed to be compatible with macOS lipo, written in golang.";

```suggestion
    description = "Designed to be compatible with macOS lipo, written in golang";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
