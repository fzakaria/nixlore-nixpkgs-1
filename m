From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.laspy: Add fast lazrs backend
Date: Wed, 09 Jul 2025 08:26:38 +0000
Message-ID: <423671.rc2194393896@nixpkgs.nixlore.dev>
In-Reply-To: <423671.patch.780b0fcd9a37@nixpkgs.nixlore.dev>
References: <423671@nixpkgs.nixlore.dev> <423671.patch.780b0fcd9a37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423671#discussion_r2194393896
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lazrs/default.nix b/pkgs/development/python-modules/lazrs/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    inherit src;
> +    name = "${pname}-${version}";
> +    hash = "sha256-GVb34eznC5/TA/SpvDq9uJ9M3nUTfx0KyfRFd4WUyCI=";
> +  };
> +
> +  pythonImportsCheck = [ "lazrs" ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
