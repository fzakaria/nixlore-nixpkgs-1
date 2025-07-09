From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.laspy: Add fast lazrs backend
Date: Wed, 09 Jul 2025 08:27:23 +0000
Message-ID: <423671.rc2194395475@nixpkgs.nixlore.dev>
In-Reply-To: <423671.patch.780b0fcd9a37@nixpkgs.nixlore.dev>
References: <423671@nixpkgs.nixlore.dev> <423671.patch.780b0fcd9a37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423671#discussion_r2194395475
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lazrs/default.nix b/pkgs/development/python-modules/lazrs/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  pythonImportsCheck = [ "lazrs" ];
> +
> +  meta = with lib; {
> +    description = "Python bindings for laz-rs";
> +    homepage = "https://github.com/laz-rs/laz-rs-python";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [

```suggestion
    maintainers = with lib.maintainers; [
```
