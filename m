From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxsuite-nlp: init at 0.7.1
Date: Thu, 12 Sep 2024 01:10:20 +0000
Message-ID: <340476.rc1755939485@nixpkgs.nixlore.dev>
In-Reply-To: <340476.patch.c3cc52fe6bd5@nixpkgs.nixlore.dev>
References: <340476@nixpkgs.nixlore.dev> <340476.patch.c3cc52fe6bd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340476#discussion_r1755939485
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigenrand/package.nix b/pkgs/by-name/ei/eigenrand/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  cmakeFlags = [ "-DCMAKE_CTEST_ARGUMENTS=--exclude-regex;EigenRand-test" ];
> +
> +  meta = {
> +    description = "Fastest Random Distribution Generator for Eigen";
> +    homepage = "https://github.com/bab2min/EigenRand";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ nim65s ];

missing `platforms`
