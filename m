From: "djds" <djds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] coredns: 1.11.3 -> 1.12.1
Date: Sun, 20 Apr 2025 16:33:48 +0000
Message-ID: <400104.rc2051761558@nixpkgs.nixlore.dev>
In-Reply-To: <400104.rc2051751247@nixpkgs.nixlore.dev>
References: <400104@nixpkgs.nixlore.dev> <400104.rc2051751247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400104#discussion_r2051761558
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
> @@ -103,15 +104,22 @@ buildGoModule rec {
> [...]
> +        ;
> +    in
> +    {
> +      homepage = "https://coredns.io";
> +      description = "DNS server that runs middleware";
> +      mainProgram = "coredns";
> +      license = licenses.asl20;
> +      maintainers = with maintainers; [

Fine. I've updated this. It's worth pointing out that it has been taking 4 months to bump a package version and that all of these hygiene changes might not be the most encouraging way to get people to contribute software updates generally.
