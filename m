From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nav: init at 1.2.1
Date: Mon, 25 Nov 2024 20:53:39 +0000
Message-ID: <356071.rc1857333048@nixpkgs.nixlore.dev>
In-Reply-To: <356071.patch.b9ad375933e3@nixpkgs.nixlore.dev>
References: <356071@nixpkgs.nixlore.dev> <356071.patch.b9ad375933e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356071#discussion_r1857333048
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nav/package.nix b/pkgs/by-name/na/nav/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "The Interactive and Stylish Replacement for ls & cd";

```suggestion
    description = "Interactive and stylish replacement for ls & cd";
```
