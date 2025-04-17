From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sh4d0wup: init at 0.11.0
Date: Thu, 17 Apr 2025 20:57:47 +0000
Message-ID: <395433.rc2049638206@nixpkgs.nixlore.dev>
In-Reply-To: <395433.patch.68f90f4481c4@nixpkgs.nixlore.dev>
References: <395433@nixpkgs.nixlore.dev> <395433.patch.68f90f4481c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395433#discussion_r2049638206
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sh4d0wup/package.nix b/pkgs/by-name/sh/sh4d0wup/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  checkInputs = [ sequoia-sq ];
> +  preCheck = ''
> +    export XDG_DATA_DIRS=$XDG_DATA_DIRS:${shared-mime-info}/share
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheck = [ versionCheckHook ];

#399584
```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
```
