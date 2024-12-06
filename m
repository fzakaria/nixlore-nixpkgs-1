From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {gama-tui,gocovsh,golds,pkgsite,tcount}: init
Date: Fri, 06 Dec 2024 14:33:37 +0000
Message-ID: <358316.rc1873434882@nixpkgs.nixlore.dev>
In-Reply-To: <358316.patch.daec649173fa@nixpkgs.nixlore.dev>
References: <358316@nixpkgs.nixlore.dev> <358316.patch.daec649173fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358316#discussion_r1873434882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golds/package.nix b/pkgs/by-name/go/golds/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = golds;
> +    version = "v${version}";
> +  };
> +
> +  meta = {
> +    description = "An experimental Go local docs server/generator and code reader implemented with some fresh ideas";

```suggestion
    description = "Experimental Go local docs server/generator and code reader implemented with some fresh ideas";
```
