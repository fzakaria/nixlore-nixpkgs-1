From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sou: init at 0.2.0
Date: Sun, 06 Apr 2025 00:35:51 +0000
Message-ID: <395190.rc2030001759@nixpkgs.nixlore.dev>
In-Reply-To: <395190.patch.46a0f9f9004b@nixpkgs.nixlore.dev>
References: <395190@nixpkgs.nixlore.dev> <395190.patch.46a0f9f9004b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395190#discussion_r2030001759
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sou/package.nix b/pkgs/by-name/so/sou/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheck = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Tool for exploring files in container image layers";
> +    homepage = "https://github.com/knqyf263/sou";

```
changelog = "https://github.com/knqyf263/sou/releases/tag/v${finalAttrs.version}";
```
We should add the changelog since the project publishes it
