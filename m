From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satochip-utils: init at 0.4.0-beta
Date: Mon, 28 Apr 2025 22:51:31 +0000
Message-ID: <402608.rc2064962706@nixpkgs.nixlore.dev>
In-Reply-To: <402608.patch.d9b65240445b@nixpkgs.nixlore.dev>
References: <402608@nixpkgs.nixlore.dev> <402608.patch.d9b65240445b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402608#discussion_r2064962706
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satochip-utils/package.nix b/pkgs/by-name/sa/satochip-utils/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  lib,
> +  python3Packages,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "Satochip-Utils";
> +  version = "0.3.0-beta";

```suggestion
  version = "0.3.0-beta";
  pyproject = true;
```
