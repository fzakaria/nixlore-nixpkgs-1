From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devcontainer: init at 0.58.0
Date: Sat, 06 Apr 2024 17:24:42 +0000
Message-ID: <301313.rc1554643458@nixpkgs.nixlore.dev>
In-Reply-To: <301313.patch.434ecb8a6d65@nixpkgs.nixlore.dev>
References: <301313@nixpkgs.nixlore.dev> <301313.patch.434ecb8a6d65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301313#discussion_r1554643458
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devcontainer/package.nix b/pkgs/by-name/de/devcontainer/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "devcontainer";
> +  version = "0.58.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "devcontainers";
> +    repo = "cli";
> +    rev = "v${version}";

```suggestion
    rev = "v${finalAttrs.version}";
```
