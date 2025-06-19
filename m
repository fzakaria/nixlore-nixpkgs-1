From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeliner: init at 0-unstable-2024-08-05
Date: Thu, 19 Jun 2025 08:04:21 +0000
Message-ID: <412417.rc2156402132@nixpkgs.nixlore.dev>
In-Reply-To: <412417.patch.dafd0230ce99@nixpkgs.nixlore.dev>
References: <412417@nixpkgs.nixlore.dev> <412417.patch.dafd0230ce99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412417#discussion_r2156402132
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timeliner/package.nix b/pkgs/by-name/ti/timeliner/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mv $out/bin/main $out/bin/timeliner
> +  '';
> +
> +  meta = {
> +    description = "Rewrite of mactime, a bodyfile reader";
> +    homepage = "https://github.com/airbus-cert/timeliner";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.all;

```suggestion
```
