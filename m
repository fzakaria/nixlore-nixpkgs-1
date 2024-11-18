From: "pi8027" <pi8027@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.lemma-overloading: init at 8.12
Date: Mon, 18 Nov 2024 10:12:37 +0000
Message-ID: <355908.rc1846266746@nixpkgs.nixlore.dev>
In-Reply-To: <355908.rc1844047875@nixpkgs.nixlore.dev>
References: <355908@nixpkgs.nixlore.dev> <355908.rc1844047875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355908#discussion_r1846266746
X-GitHub-Login: pi8027
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/lemma-overloading/default.nix b/pkgs/development/coq-modules/lemma-overloading/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  releaseRev = v: "v${v}";
> +
> +  propagatedBuildInputs = [ mathcomp-ssreflect ];
> +
> +  meta = {
> +    description = "Libraries demonstrating design patterns for programming and proving with canonical structures in Coq";
> +    maintainers = with lib.maintainers; [ cohencyril ];
> +  };

Fixed.
