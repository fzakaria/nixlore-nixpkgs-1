From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] video2x: init at 6.4.0
Date: Mon, 24 Feb 2025 03:53:06 +0000
Message-ID: <384665.rc1967015319@nixpkgs.nixlore.dev>
In-Reply-To: <384665.patch.d72a965501d4@nixpkgs.nixlore.dev>
References: <384665@nixpkgs.nixlore.dev> <384665.patch.d72a965501d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384665#discussion_r1967015319
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/video2x/package.nix b/pkgs/by-name/vi/video2x/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-gjj8ODJRB/CgihQNBpuu49uAxax0cLClFsxoMYP1+S0=";
> +  };
> +
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
remove with lib; as it increases eval times
