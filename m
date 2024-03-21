From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resorter: init at 0-unstable-2023-07-14
Date: Thu, 21 Mar 2024 01:43:47 +0000
Message-ID: <291453.rc1533137909@nixpkgs.nixlore.dev>
In-Reply-To: <291453.rc1530681239@nixpkgs.nixlore.dev>
References: <291453@nixpkgs.nixlore.dev> <291453.rc1530681239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291453#discussion_r1533137909
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resorter/package.nix b/pkgs/by-name/re/resorter/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    mkdir -pv $out/bin/
> +    cp -v resorter.r $out/bin/resorter
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A tool to sort a list of items based on pairwise comparisons";

I decline. It is more readable with this particle.
