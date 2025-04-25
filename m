From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] n26: init at unstable-2025-04-24
Date: Fri, 25 Apr 2025 15:24:58 +0000
Message-ID: <401558.rc2060453812@nixpkgs.nixlore.dev>
In-Reply-To: <401558.patch.4a2d572e28a7@nixpkgs.nixlore.dev>
References: <401558@nixpkgs.nixlore.dev> <401558.patch.4a2d572e28a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401558#discussion_r2060453812
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n2/n26/package.nix b/pkgs/by-name/n2/n26/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  vendorHash = "sha256-7f5Ok8iqcGLZnUXwiIEDklQPFynklmmWxg/xbOv0qHc=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +

```suggestion

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  
```
