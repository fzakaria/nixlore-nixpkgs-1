From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gepetto-viewer: init at 5.1.0
Date: Sun, 18 Aug 2024 15:46:33 +0000
Message-ID: <324018.rc1721006452@nixpkgs.nixlore.dev>
In-Reply-To: <324018.patch.92e27aee5ff2@nixpkgs.nixlore.dev>
References: <324018@nixpkgs.nixlore.dev> <324018.patch.92e27aee5ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324018#discussion_r1721006452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qg/qgv/package.nix b/pkgs/by-name/qg/qgv/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "qgv";
> +  version = "1.3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "gepetto";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "qgv";
```
