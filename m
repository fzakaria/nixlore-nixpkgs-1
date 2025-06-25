From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdqsort: init at unstable-2021-03-14
Date: Wed, 25 Jun 2025 11:41:34 +0000
Message-ID: <417794.rc2166508722@nixpkgs.nixlore.dev>
In-Reply-To: <417794.rc2166489860@nixpkgs.nixlore.dev>
References: <417794@nixpkgs.nixlore.dev> <417794.rc2166489860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417794#discussion_r2166508722
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdqsort/package.nix b/pkgs/by-name/pd/pdqsort/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Novel sorting algorithm that combines the fast average case of randomized quicksort with the fast worst case of heapsort";
> +    homepage = "https://github.com/orlp/pdqsort";
> +    license = lib.licenses.zlib;
> +    maintainers = with lib.maintainers; [ jherland ];
> +    platforms = lib.platforms.x86_64;

You're right, it's the benchmark that is x86_64-only. Will fix.
