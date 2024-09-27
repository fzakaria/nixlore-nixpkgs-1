From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Cups browsed 2.x
Date: Fri, 27 Sep 2024 10:02:28 +0000
Message-ID: <338374.rc1778365545@nixpkgs.nixlore.dev>
In-Reply-To: <338374.patch.5fcfd768aba2@nixpkgs.nixlore.dev>
References: <338374@nixpkgs.nixlore.dev> <338374.patch.5fcfd768aba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338374#discussion_r1778365545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pappl-retrofit/package.nix b/pkgs/by-name/pa/pappl-retrofit/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    {
> +      description = "PPD/Classic CUPS driver retro-fit Printer Application Library";
> +      inherit homepage;
> +      changelog = "${homepage}/releases/tag/${version}";
> +      license = licenses.asl20;
> +      maintainers = with maintainers; [ tmarkus ];
> +      platforms = platforms.unix;
> +    };

```suggestion
  meta = {
    description = "PPD/Classic CUPS driver retro-fit Printer Application Library";
    homepage = "https://github.com/OpenPrinting/pappl-retrofit";
    changelog = "https://github.com/OpenPrinting/pappl-retrofit/releases/tag/${version}";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ tmarkus ];
    platforms = lib.platforms.unix;
  };
```
