From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensurge: init at 0.6.1.2, surgescript: init at 0.6.1
Date: Fri, 18 Apr 2025 16:45:55 +0000
Message-ID: <399784.rc2050862773@nixpkgs.nixlore.dev>
In-Reply-To: <399784.patch.ba28a10b1a5b@nixpkgs.nixlore.dev>
References: <399784@nixpkgs.nixlore.dev> <399784.patch.ba28a10b1a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399784#discussion_r2050862773
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensurge/package.nix b/pkgs/by-name/op/opensurge/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    "-DDESKTOP_METAINFO_PATH=${placeholder "out"}/share/metainfo"
> +    "-DDESKTOP_ENTRY_PATH=${placeholder "out"}/share/applications"
> +    "-DWANT_BUILD_DATE=OFF"
> +  ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/opensurge";
> +  versionCheckProgramArg = "--version";

nit: both of these are default so they can be removed
```suggestion
```
