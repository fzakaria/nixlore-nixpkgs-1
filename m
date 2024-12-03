From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conduktor-ctl: init at 0.4.0
Date: Tue, 03 Dec 2024 13:10:05 +0000
Message-ID: <355458.rc1867696774@nixpkgs.nixlore.dev>
In-Reply-To: <355458.patch.b5e8ee3b3abf@nixpkgs.nixlore.dev>
References: <355458@nixpkgs.nixlore.dev> <355458.patch.b5e8ee3b3abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355458#discussion_r1867696774
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conduktor-ctl/package.nix b/pkgs/by-name/co/conduktor-ctl/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    '';
> +
> +  meta = {
> +    description = "CLI tool to interact with the Conduktor Console and Gateway";
> +    mainProgram = "conduktor";
> +    homepage = "https://github.com/conduktor/ctl";
> +    license = lib.licenses.asl20;
> +    nativeInstallCheckInputs = [ versionCheckHook ];

```suggestion
```
