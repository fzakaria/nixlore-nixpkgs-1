From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedscope: init at 1.22.2
Date: Wed, 07 May 2025 10:29:06 +0000
Message-ID: <402996.rc2077323524@nixpkgs.nixlore.dev>
In-Reply-To: <402996.patch.7a049cc82294@nixpkgs.nixlore.dev>
References: <402996@nixpkgs.nixlore.dev> <402996.patch.7a049cc82294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402996#discussion_r2077323524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speedscope/package.nix b/pkgs/by-name/sp/speedscope/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "A fast, interactive web-based viewer for performance profiles";

```suggestion
    description = "Fast and interactive web-based viewer for performance profiles";
```
