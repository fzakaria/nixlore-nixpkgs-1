From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoverdm: init at 0.20
Date: Sun, 18 Feb 2024 16:18:12 +0000
Message-ID: <289757.rc1493799485@nixpkgs.nixlore.dev>
In-Reply-To: <289757.patch.f29636e5c20b@nixpkgs.nixlore.dev>
References: <289757@nixpkgs.nixlore.dev> <289757.patch.f29636e5c20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289757#discussion_r1493799485
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recoverdm/package.nix b/pkgs/by-name/re/recoverdm/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  postInstall = ''
> +    installManPage docs/recoverdm.1
> +  '';
> +
> +  meta = with lib; {
> +    description = "Recover damaged CD DVD and disks with bad sectors";
> +    mainProgram = "recoverdm";
> +    homepage = "https://github.com/D3vil0p3r/recoverdm";

The upstream developer/maintainer of `recoverdm` is still active. Perhaps is @folkertvanheusden up to re-publish the source.
