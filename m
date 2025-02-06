From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpt4all: 3.4.2 -> 3.9.0
Date: Thu, 06 Feb 2025 15:34:12 +0000
Message-ID: <372723.rc1944942022@nixpkgs.nixlore.dev>
In-Reply-To: <372723.rc1944280192@nixpkgs.nixlore.dev>
References: <372723@nixpkgs.nixlore.dev> <372723.rc1944280192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372723#discussion_r1944942022
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckx/package.nix b/pkgs/by-name/du/duckx/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    # https://github.com/amiremohamadi/DuckX/issues/92
> +    "-DCMAKE_CXX_STANDARD=14"
> +  ];
> +
> +  meta = with lib; {

Sorry, I meant to remove `with lib;` here and prepend `lib.` where necessary below.
The usage of the `with` pattern is discouraged as it can have weird behaviors.
