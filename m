From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brainstem: init at 2.10.5
Date: Tue, 09 Apr 2024 21:58:19 +0000
Message-ID: <302833.rc1558344876@nixpkgs.nixlore.dev>
In-Reply-To: <302833.patch.ea9ad6758f16@nixpkgs.nixlore.dev>
References: <302833@nixpkgs.nixlore.dev> <302833.patch.ea9ad6758f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302833#discussion_r1558344876
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brainstem/package.nix b/pkgs/by-name/br/brainstem/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    cp docs/* $doc/
> +    cp {license,version}.txt $doc/
> +
> +    mkdir -p $lib/lib
> +    cp api/lib/libBrainStem2.* $lib/lib
> +
> +    mkdir -p $dev/include
> +    cp -R api/lib/BrainStem2 $dev/include/

Includes under `lib/`, pretty
