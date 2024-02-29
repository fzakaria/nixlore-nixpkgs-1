From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpustat: init at 0.1.5
Date: Thu, 29 Feb 2024 22:45:20 +0000
Message-ID: <292338.rc1508279240@nixpkgs.nixlore.dev>
In-Reply-To: <292338.patch.db0bcdd637d7@nixpkgs.nixlore.dev>
References: <292338@nixpkgs.nixlore.dev> <292338.patch.db0bcdd637d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292338#discussion_r1508279240
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpustat/package.nix b/pkgs/by-name/gp/gpustat/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "gpustat";
> +  version = "0.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "arduano";
> +    repo = pname;

```suggestion
    repo = "gpustat";
```

backrefrencing pname is discouraged, see #277994
