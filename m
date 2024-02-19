From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoverdm: init at 0.20
Date: Mon, 19 Feb 2024 01:55:24 +0000
Message-ID: <289757.rc1493922281@nixpkgs.nixlore.dev>
In-Reply-To: <289757.rc1493799485@nixpkgs.nixlore.dev>
References: <289757@nixpkgs.nixlore.dev> <289757.rc1493799485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289757#discussion_r1493922281
X-GitHub-Login: ghost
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

if there is no available primary source, i'd prefer using a well known secondary source, like https://salsa.debian.org/pkg-security-team/recoverdm.
