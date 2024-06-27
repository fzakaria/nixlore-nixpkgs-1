From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudic: init at 13.5.2
Date: Thu, 27 Jun 2024 11:26:38 +0000
Message-ID: <322461.rc1656964860@nixpkgs.nixlore.dev>
In-Reply-To: <322461.patch.3b9f4e913bed@nixpkgs.nixlore.dev>
References: <322461@nixpkgs.nixlore.dev> <322461.patch.3b9f4e913bed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322461#discussion_r1656964860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  meta = {
> +    description = "Authoritative English Dictionary Software Essential Tools for English Learners";
> +    homepage = "https://www.eudic.net/v4/en/app/eudic";
> +    platforms = [ "x86_64-linux" ];
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ onedragon ];
> +    mainProgram = "eudic";
> +    hydraPlatforms = [];

```suggestion
```
that is done automatically for unfree packages
