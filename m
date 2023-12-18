From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overskride: init at 0.5.6
Date: Mon, 18 Dec 2023 22:01:53 +0000
Message-ID: <269055.rc1430693339@nixpkgs.nixlore.dev>
In-Reply-To: <269055.patch.7072750af58e@nixpkgs.nixlore.dev>
References: <269055@nixpkgs.nixlore.dev> <269055.patch.7072750af58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269055#discussion_r1430693339
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overskride/package.nix b/pkgs/by-name/ov/overskride/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-syQzHHT0s15oj8Yl2vhgyXlPI8UxOqIXGDqFeUc/dJQ=";
> +  };
> +
> +in stdenv.mkDerivation {

```suggestion
in rustPlatform.buildRustPackage {
```
