From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swap-keys: init at 1.0.0
Date: Mon, 02 Dec 2024 11:19:34 +0000
Message-ID: <323070.rc1865676319@nixpkgs.nixlore.dev>
In-Reply-To: <323070.patch.0e22feba9dce@nixpkgs.nixlore.dev>
References: <323070@nixpkgs.nixlore.dev> <323070.patch.0e22feba9dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323070#discussion_r1865676319
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/interception-tools/swap-keys.nix b/pkgs/tools/inputmethods/interception-tools/swap-keys.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "swap-keys";
> +  version = "v1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "amfranz";
> +    repo = "swap-keys";
> +    rev = finalAttrs.version;

```suggestion
    rev = "refs/tags/v${finalAttrs.version};
```
