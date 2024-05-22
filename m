From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lang: init at 0.3.1-alpha
Date: Wed, 22 May 2024 21:30:14 +0000
Message-ID: <313774.rc1610675291@nixpkgs.nixlore.dev>
In-Reply-To: <313774.patch.a5a479363d84@nixpkgs.nixlore.dev>
References: <313774@nixpkgs.nixlore.dev> <313774.patch.a5a479363d84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313774#discussion_r1610675291
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "amber-lang";
> +  version = "0.3.1-alpha";
> +
> +  src = fetchFromGitHub {
> +    owner = "Ph0enixKM";
> +    repo = "Amber";
> +    rev = "${version}";

Its already a string, I don't believe you need to use `${}`
```suggestion
    rev = version;
```
