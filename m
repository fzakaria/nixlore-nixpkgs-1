From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudpan189-go: init at 0.1.3
Date: Sat, 02 Nov 2024 17:38:56 +0000
Message-ID: <312964.rc1826607383@nixpkgs.nixlore.dev>
In-Reply-To: <312964.patch.627542ea2d29@nixpkgs.nixlore.dev>
References: <312964@nixpkgs.nixlore.dev> <312964.patch.627542ea2d29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312964#discussion_r1826607383
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudpan189-go/package.nix b/pkgs/by-name/cl/cloudpan189-go/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      sed -i '/go:linkname/d' $out/github.com/tickstep/library-go/expires/expires.go
> +    '';
> +  };
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;

```suggestion
```
Has no effect currently.
