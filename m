From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brainstem: init at 2.10.5
Date: Wed, 10 Apr 2024 09:07:15 +0000
Message-ID: <302833.rc1559108396@nixpkgs.nixlore.dev>
In-Reply-To: <302833.rc1558344876@nixpkgs.nixlore.dev>
References: <302833@nixpkgs.nixlore.dev> <302833.rc1558344876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302833#discussion_r1559108396
X-GitHub-Login: flokli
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

Yeah, I didn't decide how the files in the archive are structured :-D
