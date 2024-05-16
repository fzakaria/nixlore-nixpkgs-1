From: "bwkam" <bwkam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Thu, 16 May 2024 18:03:07 +0000
Message-ID: <310701.rc1603809051@nixpkgs.nixlore.dev>
In-Reply-To: <310701.rc1603786394@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.rc1603786394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1603809051
X-GitHub-Login: bwkam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotify/package.nix b/pkgs/by-name/zo/zotify/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    owner = "zotify-dev";
> +    repo = "zotify";
> +    rev = "5da27d32a1f522e80a3129c61f939b1934a0824a";
> +    hash = "sha256-KA+Q4sk+riaFTybRQ3aO5lgPg4ECZE6G+By+x2uP/VM=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace ./setup.cfg --replace-fail "protobuf==3.20.1" "protobuf"

I've tried, but it still isn't getting relaxed: `>   - protobuf==3.20.1 not satisfied by version 4.21.12`
