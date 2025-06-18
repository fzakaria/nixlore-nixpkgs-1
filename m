From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nero-umu: init at 1.1.1
Date: Wed, 18 Jun 2025 11:22:18 +0000
Message-ID: <417756.rc2154349626@nixpkgs.nixlore.dev>
In-Reply-To: <417756.patch.07bf7cc418af@nixpkgs.nixlore.dev>
References: <417756@nixpkgs.nixlore.dev> <417756.patch.07bf7cc418af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417756#discussion_r2154349626
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nero-umu/package.nix b/pkgs/by-name/ne/nero-umu/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    homepage = "https://github.com/SeongGino/Nero-umu";
> +    description = "Fast and efficient Proton prefix runner and manager using umu as backend";
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "nero-umu";
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [
> +      ern775
> +      blghnks

```suggestion
      blghnks
      keenanweaver
```

I would like to be a maintainer. :smile:
