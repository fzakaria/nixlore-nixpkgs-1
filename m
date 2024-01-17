From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nomad: nomad_1_6 -> nomad_1_7, nomad_1_7: 1.7.2 -> 1.7.3. nomad_1_6: 1.6.5 -> 1.6.6, nomad_1_5: 1.5.12 -> 1.5.13, nomad_1_4: remove
Date: Wed, 17 Jan 2024 15:49:47 +0000
Message-ID: <281424.rc1455912818@nixpkgs.nixlore.dev>
In-Reply-To: <281424.patch.36cd764d38b5@nixpkgs.nixlore.dev>
References: <281424@nixpkgs.nixlore.dev> <281424.patch.36cd764d38b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281424#discussion_r1455912818
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
> @@ -52,22 +51,15 @@ rec {
> [...]
> -    buildGoModule = buildGo120Module;
> -    version = "1.4.12";
> -    sha256 = "sha256-dO98FOaO5MB5pWzeF705s/aBDTaF0OyWnVxWGB91suI=";
> -    vendorHash = "sha256-D5TcTZa64Jr47u4mrTXK4lUIC5gfBQNVgL6QKh1CaQM=";
> -    license = lib.licenses.mpl20;
> -    passthru.tests.nomad = nixosTests.nomad;
> -  };
> +  nomad_1_4 = throw "nomad_1_4 was removed - you can use nomad_1_5 or an older nixpkgs revision";

Thanks for PR, could you include this in changelog?
