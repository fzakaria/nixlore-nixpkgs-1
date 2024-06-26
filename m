From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Wed, 26 Jun 2024 18:50:37 +0000
Message-ID: <279011.rc1655371840@nixpkgs.nixlore.dev>
In-Reply-To: <279011.patch.0e639f2cc077@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.patch.0e639f2cc077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1655371840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gancio/package.nix b/pkgs/by-name/ga/gancio/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    updateScript = ./update.sh;
> +    tests = {
> +      inherit (nixosTests) gancio;
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "A shared agenda for local communities, running on nodejs.";

```suggestion
    description = "Shared agenda for local communities, running on nodejs";
```
