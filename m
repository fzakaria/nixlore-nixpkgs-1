From: "TheTaoOfSu" <TheTaoOfSu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bootloadhid
Date: Wed, 21 May 2025 14:18:21 +0000
Message-ID: <409104.rc2100424200@nixpkgs.nixlore.dev>
In-Reply-To: <409104.rc2098443997@nixpkgs.nixlore.dev>
References: <409104@nixpkgs.nixlore.dev> <409104.rc2098443997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409104#discussion_r2100424200
X-GitHub-Login: TheTaoOfSu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bootloadhid/package.nix b/pkgs/by-name/bo/bootloadhid/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    cd commandline/
> +    make
> +
> +    runHook postBuild
> +  '';

I made this change. Thank you for pointing out this feature.
