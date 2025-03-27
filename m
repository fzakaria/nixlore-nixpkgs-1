From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Thu, 27 Mar 2025 00:47:08 +0000
Message-ID: <393448.rc2015186794@nixpkgs.nixlore.dev>
In-Reply-To: <393448.patch.87abb89f9cfb@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.patch.87abb89f9cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2015186794
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  vendorHash = "sha256-MK7lEBKMVZv4jbYY2Vf0zYjw7YV+13tB0HkO3tCqzEI=";
> +
> +  meta = {
> +    homepage = "https://github.com/openpubkey/opkssh";
> +    description = "Integrating SSO with SSH - short-lived SSH keys with an OpenID provider";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.johnrichardrinehart ];
> +    mainProgram = pname;

```suggestion
    mainProgram = "opkssh";
```
Please, do not re-use `pname` here.
