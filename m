From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basilk: init at 0.2.0
Date: Fri, 22 Nov 2024 14:47:52 +0000
Message-ID: <350812.rc1854028018@nixpkgs.nixlore.dev>
In-Reply-To: <350812.patch.aa1cc643da0c@nixpkgs.nixlore.dev>
References: <350812@nixpkgs.nixlore.dev> <350812.patch.aa1cc643da0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350812#discussion_r1854028018
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basilk/package.nix b/pkgs/by-name/ba/basilk/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "basilk";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "gabalpha";
> +    repo = pname;

```suggestion
    repo = "basilk";
```
