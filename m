From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ginko: init at 0.0.8
Date: Mon, 17 Feb 2025 13:39:36 +0000
Message-ID: <382791.rc1958259808@nixpkgs.nixlore.dev>
In-Reply-To: <382791.rc1958224715@nixpkgs.nixlore.dev>
References: <382791@nixpkgs.nixlore.dev> <382791.rc1958224715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382791#discussion_r1958259808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/ginko/package.nix b/pkgs/by-name/gi/ginko/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "ginko";
> +  version = "0.0.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "Schottkyc137";
> +    repo = "ginko";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
