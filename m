From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cute-sway-recorder: init at 0-unstable-2024-05-05
Date: Thu, 22 Aug 2024 11:37:35 +0000
Message-ID: <317398.rc1726890548@nixpkgs.nixlore.dev>
In-Reply-To: <317398.patch.86de9bf7122e@nixpkgs.nixlore.dev>
References: <317398@nixpkgs.nixlore.dev> <317398.patch.86de9bf7122e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317398#discussion_r1726890548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cute-sway-recorder/package.nix b/pkgs/by-name/cu/cute-sway-recorder/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    hash = "sha256-3VSpVehcCQsId3J4Sp3jNXZuTocHFCUVXCBXdDcvfvM=";
> +  };
> +
> +  pyproject = true;
> +
> +  nativeBuildInputs = [
> +    python3.pkgs.poetry-core
> +    poetry

```suggestion
```
both shouldn't be required to build the package
