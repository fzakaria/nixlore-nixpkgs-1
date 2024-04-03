From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptouch-print: 1.4.3 -> 1.5-unstable-2024-02-11
Date: Wed, 03 Apr 2024 09:31:46 +0000
Message-ID: <300353.rc1549340794@nixpkgs.nixlore.dev>
In-Reply-To: <300353.patch.57f9cc103f1e@nixpkgs.nixlore.dev>
References: <300353@nixpkgs.nixlore.dev> <300353.patch.57f9cc103f1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300353#discussion_r1549340794
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ptouch-print/default.nix b/pkgs/misc/ptouch-print/default.nix
> @@ -1,33 +1,49 @@
> [...]
> +
> +    mkdir -p $out/bin
> +    mv ptouch-print $out/bin
> +
> +    runHook postInstall
> +  '';
> +
>    meta = with lib; {

Same as for arguments, meta should probably be alphabetical.
