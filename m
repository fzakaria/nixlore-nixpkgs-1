From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slint-viewer: init at 1.10.0
Date: Thu, 17 Apr 2025 20:58:01 +0000
Message-ID: <394944.rc2049638465@nixpkgs.nixlore.dev>
In-Reply-To: <394944.patch.dc2a52164dc5@nixpkgs.nixlore.dev>
References: <394944@nixpkgs.nixlore.dev> <394944.patch.dc2a52164dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394944#discussion_r2049638465
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slint-viewer/package.nix b/pkgs/by-name/sl/slint-viewer/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      wrapQtAppsHook
> +    ]
> +  );
> +
> +  # There are no tests
> +  doCheck = false;
> +  doInstallCheck = true;
> +  nativeInstallCheck = [ versionCheckHook ];

#399584
```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
```
