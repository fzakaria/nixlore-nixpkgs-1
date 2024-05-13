From: "bwkam" <bwkam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Mon, 13 May 2024 18:27:14 +0000
Message-ID: <310701.rc1598879655@nixpkgs.nixlore.dev>
In-Reply-To: <310701.rc1597803025@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.rc1597803025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1598879655
X-GitHub-Login: bwkam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotify/package.nix b/pkgs/by-name/zo/zotify/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    hash = "sha256-KA+Q4sk+riaFTybRQ3aO5lgPg4ECZE6G+By+x2uP/VM=";
> +  };
> +
> +  patchPhase = ''
> +    substituteInPlace ./setup.cfg --replace-fail "protobuf==3.20.1" "protobuf"
> +  '';
> +
> +  pyproject = true;

I'm not sure if I understood that correctly, can you check if it's good now?
