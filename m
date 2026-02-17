From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks: init at 0.1.7
Date: Tue, 17 Feb 2026 13:12:39 +0000
Message-ID: <424406.rc2816976638@nixpkgs.nixlore.dev>
In-Reply-To: <424406.patch.8e36f8927447@nixpkgs.nixlore.dev>
References: <424406@nixpkgs.nixlore.dev> <424406.patch.8e36f8927447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424406#discussion_r2816976638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foks/package.nix b/pkgs/by-name/fo/foks/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    hash = "sha256-/+Z/afzj5y4CVU3qRymSIUzCabT2jAEBlKKoYgKlPRE=";
> +  };
> +
> +  vendorHash = "sha256-nTHsYMQjVaQM+g2MM++/BDVYfzIM4CaMM6eK5GQE6Cc=";
> +
> +  postPatch = ''
> +    cd ./server/web/templates
> +    ${templFoks}/bin/templ generate

```suggestion
    templ generate
```
same as above
