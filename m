From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensplat: init at 1.1.2
Date: Sun, 21 Apr 2024 03:39:24 +0000
Message-ID: <305300.rc1573581055@nixpkgs.nixlore.dev>
In-Reply-To: <305300.rc1573555753@nixpkgs.nixlore.dev>
References: <305300@nixpkgs.nixlore.dev> <305300.rc1573555753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305300#discussion_r1573581055
X-GitHub-Login: jcaesar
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

Are you using some specific formatter for this? (Probably not, given the whitespacing error there. I think I used nixfmt-rfc-style. Having the two lists at different indentation levels looks weird to me, but oh well. I applied the style you suggest anyway.)
