From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 25 Mar 2025 19:53:35 +0000
Message-ID: <388735.rc2012841566@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2006205219@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2006205219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2012841566
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  pythonImportsCheck = [
> +    "cut_cross_entropy"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Memory-efficient cross-entropy loss implementation using Cut Cross-Entropy (CCE)";
> +    homepage = "https://github.com/apple/ml-cross-entropy";
> +    license = lib.licenses.asl20;

> > This is Apple Sample Code License. I'm doubting whether this is free license or not, mainly because it stated "Apple grants you a **personal**, non-exclusive license", but it did not limit business use particularly.
> 
> It’s fine, since they grant a “personal” licence to anyone in return for following the standard permissive licence requirements, and that licence includes permission to redistribute.
> 
> It should be added as `lib.licenses.aml`, maybe in a separate PR.

should be safe enough yes
