From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vermin: init a 1.6.0
Date: Fri, 29 Nov 2024 08:49:33 +0000
Message-ID: <356403.rc1863161324@nixpkgs.nixlore.dev>
In-Reply-To: <356403.patch.09da4761e124@nixpkgs.nixlore.dev>
References: <356403@nixpkgs.nixlore.dev> <356403.patch.09da4761e124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356403#discussion_r1863161324
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vermin/package.nix b/pkgs/by-name/ve/vermin/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/netromdk/vermin";
> +    changelog = "https://github.com/netromdk/vermin/releases/tag/v${version}";
> +    description = "Concurrently detect the minimum Python versions needed to run code";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.fidgetingbits ];

missing `mainProgram`
