From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zf: 0.9.1 -> 0.9.2
Date: Wed, 31 Jul 2024 12:10:30 +0000
Message-ID: <330890.rc1698402036@nixpkgs.nixlore.dev>
In-Reply-To: <330890.patch.12513208b9ac@nixpkgs.nixlore.dev>
References: <330890@nixpkgs.nixlore.dev> <330890.patch.12513208b9ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330890#discussion_r1698402036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zf/default.nix b/pkgs/tools/misc/zf/default.nix
> @@ -3,28 +3,29 @@
> [...]
>  
>    nativeBuildInputs = [
>      installShellFiles
> -    zig_0_11.hook
> +    zig_0_13.hook
>    ];
>  
> +  # ln -s fails with error: ... RenameAcrossMountPoints

```suggestion
```
