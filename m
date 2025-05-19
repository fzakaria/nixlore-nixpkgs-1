From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemat: init at 0.4.0
Date: Mon, 19 May 2025 21:21:06 +0000
Message-ID: <401101.rc2096504315@nixpkgs.nixlore.dev>
In-Reply-To: <401101.patch.e673213ed298@nixpkgs.nixlore.dev>
References: <401101@nixpkgs.nixlore.dev> <401101.patch.e673213ed298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401101#discussion_r2096504315
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/schemat/package.nix b/pkgs/by-name/sc/schemat/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  versionCheckHook,
> +}:

```suggestion
  nix-update-script,
}:
```
