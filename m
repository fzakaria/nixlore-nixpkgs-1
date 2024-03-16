From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf_26: init at 26.1
Date: Sat, 16 Mar 2024 15:01:14 +0000
Message-ID: <296425.rc1527185591@nixpkgs.nixlore.dev>
In-Reply-To: <296425.rc1527185291@nixpkgs.nixlore.dev>
References: <296425@nixpkgs.nixlore.dev> <296425.rc1527185291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296425#discussion_r1527185591
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24238,16 +24238,26 @@ with pkgs;
> [...]
> -  protobuf_21 = callPackage ../development/libraries/protobuf/21.nix {
> -    abseil-cpp = abseil-cpp_202103;
> -  };
> -
> -  protobuf3_20 = callPackage ../development/libraries/protobuf/3.20.nix {
> -    abseil-cpp = abseil-cpp_202103;
> -  };
> +  inherit

See https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions.
