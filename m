From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dream-html: init at 3.10.1
Date: Wed, 11 Jun 2025 04:34:53 +0000
Message-ID: <415700.rc2139171261@nixpkgs.nixlore.dev>
In-Reply-To: <415700.patch.2ced86ef529c@nixpkgs.nixlore.dev>
References: <415700@nixpkgs.nixlore.dev> <415700.patch.2ced86ef529c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415700#discussion_r2139171261
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dream-html/pure.nix b/pkgs/development/ocaml-modules/dream-html/pure.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildDunePackage {
> +  pname = "pure-html";
> +  version = "3.10.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "yawaramin";
> +    repo = "dream-html";
> +    rev = "v3.10.1";

```suggestion
    tag = "v${version}";
```
