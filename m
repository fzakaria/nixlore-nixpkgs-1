From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuist: init at 4.38.2
Date: Sun, 05 Jan 2025 09:32:35 +0000
Message-ID: <369050.rc1903231962@nixpkgs.nixlore.dev>
In-Reply-To: <369050.rc1903229535@nixpkgs.nixlore.dev>
References: <369050@nixpkgs.nixlore.dev> <369050.rc1903229535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369050#discussion_r1903231962
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuist/package.nix b/pkgs/by-name/tu/tuist/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +    mkdir -p $out/bin/
> +    ln -s $out/opt/tuist/tuist $out/bin/tuist
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {

Ok never mind, just remove it entirely then.
Thanks for trying.
