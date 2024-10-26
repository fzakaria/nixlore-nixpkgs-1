From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpar: init at 0.5
Date: Sat, 26 Oct 2024 10:09:11 +0000
Message-ID: <351259.rc1817767113@nixpkgs.nixlore.dev>
In-Reply-To: <351259.patch.4b00d53b593d@nixpkgs.nixlore.dev>
References: <351259@nixpkgs.nixlore.dev> <351259.patch.4b00d53b593d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351259#discussion_r1817767113
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xpar/package.nix b/pkgs/by-name/xp/xpar/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +    meta = {
> +      description = "An error/erasure code system guarding data integrity.";
> +      homepage = "https://github.com/kspalaiologos/xpar";
> +      changelog = "https://github.com/kspalaiologos/xpar/blob/${version}/NEWS";
> +      license = lib.licenses.gpl3Plus;
> +      maintainers = with lib.maintainers; [ mrbenjadmin ];
> +      platforms = lib.platforms.unix;

```suggestion
      platforms = lib.platforms.all;
      mainProgram = "xpar";
```
It seems to compile for Windows too.
