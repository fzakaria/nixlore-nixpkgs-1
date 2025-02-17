From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.jasmin: init at 2024.07.2
Date: Mon, 17 Feb 2025 15:55:05 +0000
Message-ID: <382064.rc1958458726@nixpkgs.nixlore.dev>
In-Reply-To: <382064.patch.ab2c7b30fafd@nixpkgs.nixlore.dev>
References: <382064@nixpkgs.nixlore.dev> <382064.patch.ab2c7b30fafd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382064#discussion_r1958458726
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/jasmin/default.nix b/pkgs/development/coq-modules/jasmin/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  owner = "jasmin-lang";
> +  repo = "jasmin";
> +
> +  inherit version;
> +  defaultVersion =
> +    with lib.versions;
> +    lib.switch [ coq.version mathcomp.version ] [
> +      { cases = [ (range "8.19" "8.20") (range "2.3" "2.3") ];

```suggestion
      { cases = [ (range "8.18" "8.20") (range "2.2" "2.3") ];
```
