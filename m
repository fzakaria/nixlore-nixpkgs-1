From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albert: change license to unfree
Date: Wed, 17 Jan 2024 07:07:38 +0000
Message-ID: <281388.rc1454768048@nixpkgs.nixlore.dev>
In-Reply-To: <281388.patch.3b505b3ed049@nixpkgs.nixlore.dev>
References: <281388@nixpkgs.nixlore.dev> <281388.patch.3b505b3ed049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281388#discussion_r1454768048
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/albert/default.nix b/pkgs/applications/misc/albert/default.nix
> @@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      homepage = "https://albertlauncher.github.io";
>      changelog = "https://github.com/albertlauncher/albert/blob/${finalAttrs.src.rev}/CHANGELOG.md";
> -    license = licenses.gpl3Plus;
> +    license = licenses.unfree;

Adding context may be useful here:

```suggestion
    # See: https://github.com/NixOS/nixpkgs/issues/279226
    license = licenses.unfree;
```
