From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryninja: init at 4.0.0
Date: Fri, 27 Dec 2024 07:57:50 +0000
Message-ID: <322496.rc1898340953@nixpkgs.nixlore.dev>
In-Reply-To: <322496.patch.04fda2b9a042@nixpkgs.nixlore.dev>
References: <322496@nixpkgs.nixlore.dev> <322496.patch.04fda2b9a042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322496#discussion_r1898340953
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binary-ninja/package.nix b/pkgs/by-name/bi/binary-ninja/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +    mkdir $out/bin
> +    ln -s $out/binaryninja $out/bin/binaryninja
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
