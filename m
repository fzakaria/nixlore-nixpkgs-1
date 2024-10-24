From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/actual: init at 24.10.1
Date: Thu, 24 Oct 2024 19:24:59 +0000
Message-ID: <347825.rc1815592606@nixpkgs.nixlore.dev>
In-Reply-To: <347825.rc1814515015@nixpkgs.nixlore.dev>
References: <347825@nixpkgs.nixlore.dev> <347825.rc1814515015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347825#discussion_r1815592606
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  passthru = {
> +    inherit offlineCache;
> +    tests = nixosTests.actual;
> +  };
> +
> +  meta = {
> +    changelog = "https://github.com/firefly-iii/firefly-iii/releases/tag/v${version}";

Oh dang, definitely not! Thanks for noticing
