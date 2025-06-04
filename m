From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpc: init at 3.0.0
Date: Wed, 04 Jun 2025 21:30:15 +0000
Message-ID: <414056.rc2127473396@nixpkgs.nixlore.dev>
In-Reply-To: <414056.patch.b3144dd06198@nixpkgs.nixlore.dev>
References: <414056@nixpkgs.nixlore.dev> <414056.patch.b3144dd06198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414056#discussion_r2127473396
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpc/package.nix b/pkgs/by-name/cp/cpc/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  meta = {
> +    description = "Text calculator with support for units and conversion";
> +    homepage = "https://github.com/probablykasper/cpc";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      s0me1newithhand7s
> +    ];
> +  };

```suggestion
    mainProgram = "cpc";
  };
```
