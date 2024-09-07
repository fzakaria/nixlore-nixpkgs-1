From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-editor: init at 0.3.0
Date: Sat, 07 Sep 2024 01:01:07 +0000
Message-ID: <340033.rc1747847269@nixpkgs.nixlore.dev>
In-Reply-To: <340033.patch.b89805566dde@nixpkgs.nixlore.dev>
References: <340033@nixpkgs.nixlore.dev> <340033.patch.b89805566dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340033#discussion_r1747847269
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-editor/package.nix b/pkgs/by-name/ni/nix-editor/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "snowfallorg";
> +    repo = "nix-editor";
> +    rev = "b5017f8d61753ce6a3a1a2aa7e474d59146a8ae3";
> +    hash = "sha256-Ne9NG7x45a8aJyAN+yYWbr/6mQHBVVkwZZ72EZHHRqw=";
> +  };
> +
> +  cargoHash = "sha256-ZWSLW+mFT+Qls2GeVPamispL8ObieXT4tDc1Go5cjL4=";

```suggestion
  cargoHash = "sha256-1OErQ+bKKInz7pQQCKW82BGODzbD9EFImBnwbiojJgk=";
```
