From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conduktor-ctl: init at 0.4.0
Date: Wed, 04 Dec 2024 11:52:01 +0000
Message-ID: <355458.rc1869338021@nixpkgs.nixlore.dev>
In-Reply-To: <355458.patch.b5e8ee3b3abf@nixpkgs.nixlore.dev>
References: <355458@nixpkgs.nixlore.dev> <355458.patch.b5e8ee3b3abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355458#discussion_r1869338021
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conduktor-ctl/package.nix b/pkgs/by-name/co/conduktor-ctl/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  doInstallCheck = true;
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  versionCheckProgram = "conduktor";

```suggestion
  versionCheckProgram = "${placeholder "out"}/bin/conduktor";
```
