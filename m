From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: 22.12 -> 24.07
Date: Tue, 30 Jul 2024 07:35:00 +0000
Message-ID: <330897.rc1696470374@nixpkgs.nixlore.dev>
In-Reply-To: <330897.patch.18258fbd151f@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev> <330897.patch.18258fbd151f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897#discussion_r1696470374
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
> @@ -16,34 +17,34 @@
> [...]
>  
>    wafConfigureFlags = [
> -    "--boost-includes=${boost179.dev}/include"
> -    "--boost-libs=${boost179.out}/lib"
> -    "--with-tests"
> +    "--boost-includes=${boost.dev}/include"
> +    "--boost-libs=${boost.out}/lib"
> +    # "--with-tests" # fatal error: boost/test/unit_test.hpp: No such file or directory

If tests are failing, I do wonder whether it's wise to update to that version instead of waiting for upstream fixes to land?
