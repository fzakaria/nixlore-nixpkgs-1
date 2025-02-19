From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetris: init at 0.1.6
Date: Wed, 19 Feb 2025 15:38:59 +0000
Message-ID: <383351.rc1961915686@nixpkgs.nixlore.dev>
In-Reply-To: <383351.patch.12b7c042bce2@nixpkgs.nixlore.dev>
References: <383351@nixpkgs.nixlore.dev> <383351.patch.12b7c042bce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383351#discussion_r1961915686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetris/package.nix b/pkgs/by-name/te/tetris/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  mkDerivation rec {
> +    pname = "tetris";
> +    version = "0.1.6";
> +    src = fetchFromGitHub {
> +      repo = "tetris";
> +      owner = "Samtay";
> +      sha256 = "sha256-xA2/n5zY01BLKlUI8BVvfuUvsqh2U23XOooTQwXkDpQ=";
> +      tag = "v${version}";

```suggestion
      tag = "v${version}";
      hash = "sha256-xA2/n5zY01BLKlUI8BVvfuUvsqh2U23XOooTQwXkDpQ=";
```
