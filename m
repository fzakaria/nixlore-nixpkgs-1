From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Sat, 03 May 2025 10:07:38 +0000
Message-ID: <403862.rc2072364927@nixpkgs.nixlore.dev>
In-Reply-To: <403862.patch.2c503c36992b@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.patch.2c503c36992b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2072364927
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "sobjectizer";
> +  version = "5.8.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "Stiffstream";
> +    repo = "sobjectizer";
> +    rev = "48240cff83d758f0e7fc413ec408536147a374ed";

```suggestion
    tag = "v.${finalAttrs.version}";
```
