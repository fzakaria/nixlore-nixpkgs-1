From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mrpack-install: init at 0.16.10
Date: Sat, 15 Feb 2025 06:11:05 +0000
Message-ID: <381959.rc1957049907@nixpkgs.nixlore.dev>
In-Reply-To: <381959.patch.a6f2e1f2f148@nixpkgs.nixlore.dev>
References: <381959@nixpkgs.nixlore.dev> <381959.patch.a6f2e1f2f148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381959#discussion_r1957049907
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mrpack-install/package.nix b/pkgs/by-name/mr/mrpack-install/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  fetchFromGitHub,
> +  installShellFiles,
> +  nix-update-script,
> +}:
> +
> +buildGoModule rec {
> +  pname = "mrpack-install";
> +  version = "0.16.10";

```suggestion
  inherit version;
```
