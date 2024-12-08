From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.bk7231tools: init at 2.0.2
Date: Sun, 08 Dec 2024 23:07:08 +0000
Message-ID: <363371.rc1875074344@nixpkgs.nixlore.dev>
In-Reply-To: <363371@nixpkgs.nixlore.dev>
References: <363371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363371#discussion_r1875074344
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bk/bk7231tools/package.nix b/pkgs/by-name/bk/bk7231tools/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +    meta = with lib; {
> +      description = "Combination of struct and dataclasses for easy parsing of binary formats";
> +      homepage = "https://github.com/kuba2k2/datastruct";
> +      license = licenses.mit;
> +      maintainers = with maintainers; [ mevatron ];
> +    };
> +  };

Could you move this to another package file, please?
