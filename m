From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.odoorpc: init at 0.10.1
Date: Sun, 06 Jul 2025 17:41:13 +0000
Message-ID: <375506.rc2188490032@nixpkgs.nixlore.dev>
In-Reply-To: <375506.patch.8e79614af67e@nixpkgs.nixlore.dev>
References: <375506@nixpkgs.nixlore.dev> <375506.patch.8e79614af67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375506#discussion_r2188490032
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/odoorpc/default.nix b/pkgs/development/python-modules/odoorpc/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "odoorpc";
> +  version = "0.10.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "OCA";
> +    repo = "odoorpc";
> +    tag = "v${version}";
> +    sha256 = "sha256-59txgRhZ6CWCamv3BVSGDDZ5Q1RDW7wC1TEsen/OD6M=";

```suggestion
    hash = "sha256-59txgRhZ6CWCamv3BVSGDDZ5Q1RDW7wC1TEsen/OD6M=";
```
