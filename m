From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf_26: init at 26.1
Date: Sat, 16 Mar 2024 14:59:47 +0000
Message-ID: <296425.rc1527185291@nixpkgs.nixlore.dev>
In-Reply-To: <296425.patch.4e3bdba7bf41@nixpkgs.nixlore.dev>
References: <296425@nixpkgs.nixlore.dev> <296425.patch.4e3bdba7bf41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296425#discussion_r1527185291
X-GitHub-Login: Stzx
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

Why use `inherit` here, just to wrap it up?
