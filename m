From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lbd: init at 0-unstable-2024-02-17
Date: Sat, 17 Feb 2024 14:47:02 +0000
Message-ID: <289525.rc1493347876@nixpkgs.nixlore.dev>
In-Reply-To: <289525.rc1493346715@nixpkgs.nixlore.dev>
References: <289525@nixpkgs.nixlore.dev> <289525.rc1493346715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289525#discussion_r1493347876
X-GitHub-Login: D3vil0p3r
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

Right. Fixed. Thank you.
