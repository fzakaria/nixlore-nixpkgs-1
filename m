From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] payloadsallthethings: init at 3.0-unstable-2024-01-21
Date: Sun, 26 May 2024 15:55:49 +0000
Message-ID: <283621.rc1615254104@nixpkgs.nixlore.dev>
In-Reply-To: <283621.patch.8adaa32ad38d@nixpkgs.nixlore.dev>
References: <283621@nixpkgs.nixlore.dev> <283621.patch.8adaa32ad38d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283621#discussion_r1615254104
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/payloadsallthethings/package.nix b/pkgs/by-name/pa/payloadsallthethings/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mkdir -p $out/share/payloadsallthethings
> +    rm CONTRIBUTING.md mkdocs.yml custom.css
> +    cp -a * $out/share/payloadsallthethings
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A list of useful payloads and bypass for Web Application Security and Pentest/CTF";

where is homepage?
