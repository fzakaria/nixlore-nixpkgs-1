From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimikatz: init at 2.2.0-20220919
Date: Sat, 10 Feb 2024 16:21:36 +0000
Message-ID: <287796.rc1485188142@nixpkgs.nixlore.dev>
In-Reply-To: <287796.patch.265d45675767@nixpkgs.nixlore.dev>
References: <287796@nixpkgs.nixlore.dev> <287796.patch.265d45675767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287796#discussion_r1485188142
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mimikatz/package.nix b/pkgs/by-name/mi/mimikatz/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "mimikatz";
> +  version = "2.2.0-20220919";
> +
> +  src = fetchzip {
> +    url = "https://github.com/gentilkiwi/mimikatz/releases/download/${finalAttrs.version}/mimikatz_trunk.zip";
> +    hash = "sha256-wmatI/rEMziBdNiA3HE3MJ0ckdpvsD+LdbB7SKOYdI0=";
> +    stripRoot=false;

```suggestion
    stripRoot = false;
```
