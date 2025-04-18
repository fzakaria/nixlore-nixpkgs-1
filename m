From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruxguitar: init at 0.5.8
Date: Fri, 18 Apr 2025 00:07:32 +0000
Message-ID: <398425.rc2049773815@nixpkgs.nixlore.dev>
In-Reply-To: <398425.patch.94cdb1e55064@nixpkgs.nixlore.dev>
References: <398425@nixpkgs.nixlore.dev> <398425.patch.94cdb1e55064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398425#discussion_r2049773815
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruxguitar/package.nix b/pkgs/by-name/ru/ruxguitar/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    libxkbcommon
> +    libgcc
> +  ];
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-W0CfLyV2YtC5lH0FV37pR5XmkCj/dQMesEXprfdePxI=";
> +  doInstallCheck = true;
> +  nativeInstallCheck = [ versionCheckHook ];

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
```
