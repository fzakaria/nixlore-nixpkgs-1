From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] changelogging: init at 0.7.0
Date: Mon, 03 Feb 2025 15:07:01 +0000
Message-ID: <372645.rc1939542706@nixpkgs.nixlore.dev>
In-Reply-To: <372645.patch.3ad21240eb23@nixpkgs.nixlore.dev>
References: <372645@nixpkgs.nixlore.dev> <372645.patch.3ad21240eb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372645#discussion_r1939542706
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/changelogging/package.nix b/pkgs/by-name/ch/changelogging/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "(CLI) tool for building changelogs from fragments";

```suggestion
    description = "CLI tool for building changelogs from fragments";
```
