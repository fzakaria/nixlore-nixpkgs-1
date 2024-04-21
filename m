From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensplat: init at 1.1.2
Date: Sun, 21 Apr 2024 23:43:44 +0000
Message-ID: <305300.rc1573970011@nixpkgs.nixlore.dev>
In-Reply-To: <305300.rc1573555753@nixpkgs.nixlore.dev>
References: <305300@nixpkgs.nixlore.dev> <305300.rc1573555753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305300#discussion_r1573970011
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    ln -s ${glm}/include/glm vendor/glm/glm
> +    ln -s ${nanoflann}/include/nanoflann.hpp vendor/nanoflann/nanoflann.hpp
> +    ln -s ${nlohmann_json}/include/nlohmann vendor/json
> +    ln -s ${cxxopts}/include/cxxopts.hpp vendor/cxxopts.hpp
> +  '';
> +
> +  nativeBuildInputs =
> +    [ cmake ninja ]

I was using the cellphone during rush, sorry the horrible.

Well, the idea is that lists should be listed one element per line. It helps making diffs smaller, since a new element will generate just a green line and a removal will generate a red/pink line.

Usually nixfmt is conservative about breaking lines.
