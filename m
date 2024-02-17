From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lbd: init at 0-unstable-2024-02-17
Date: Sat, 17 Feb 2024 14:42:47 +0000
Message-ID: <289525.rc1493346715@nixpkgs.nixlore.dev>
In-Reply-To: <289525.patch.4f38e4136c2c@nixpkgs.nixlore.dev>
References: <289525@nixpkgs.nixlore.dev> <289525.patch.4f38e4136c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289525#discussion_r1493346715
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lb/lbd/package.nix b/pkgs/by-name/lb/lbd/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Detect if a domain uses DNS and/or HTTP Load-Balancing";
> +    homepage = "https://github.com/D3vil0p3r/lbd";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.unix;
> +    license = licenses.gpl2Plus;

Hello! I think you should add the mainProgram metadata: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
