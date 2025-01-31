From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simple-completion-language-server: init at 0-unstable-2025-01-31
Date: Fri, 31 Jan 2025 20:51:39 +0000
Message-ID: <378338.rc1937969387@nixpkgs.nixlore.dev>
In-Reply-To: <378338.patch.7660fca7e3c9@nixpkgs.nixlore.dev>
References: <378338@nixpkgs.nixlore.dev> <378338.patch.7660fca7e3c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378338#discussion_r1937969387
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simple-completion-language-server/package.nix b/pkgs/by-name/si/simple-completion-language-server/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "estin";
> +    repo = pname;
> +    rev = "f6ab8e8374d046e5c6ff36cc9804dfc708b56c02";
> +    hash = "sha256-ot2h85cn2ID7GAOSJvIeKcC3uUYzS3TWQ4Ql6MzPG50=";
> +  };
> +
> +  cargoHash = "sha256-OuXKiWyHQtVQrpa20SwSYFe38h/Tcu/DypM+65NyVSk=";

```suggestion
	useFetchCargoVendor = true;
  cargoHash = "sha256-L0Xa+B5hMkVKdOD0YAyGErbgAY68CHzzeP0CLew0BMs=";
```
