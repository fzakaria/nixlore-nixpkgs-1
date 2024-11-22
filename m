From: "L1Z3" <L1Z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Fri, 22 Nov 2024 21:51:29 +0000
Message-ID: <309327.rc1854767397@nixpkgs.nixlore.dev>
In-Reply-To: <309327.rc1853479785@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.rc1853479785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r1854767397
X-GitHub-Login: L1Z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +  phome = "$out/lib/${pname}";
> +  nfd = lua51Packages.nfd;
> +in
> +buildDotnetModule rec {
> +  inherit pname;
> +
> +  # FIXME: I made up this version number.
> +  version = "24.07.06.02";

> As per [nixpkgs guidelines](https://github.com/NixOS/nixpkgs/blob/8f28bd7f1bb16e51be6688ae1bdc0c9bfe4af717/pkgs/README.md#versioning), this should be `21.01.11.07-unstable-2024-07-06`

I believe Olympus does have official versioning for each commit, listed on the Azure pipeline page [here](https://dev.azure.com/EverestAPI/Olympus/_build?definitionId=4), as well as the [GitHub Actions for each commit](https://github.com/EverestAPI/Olympus/runs/32125459742).
