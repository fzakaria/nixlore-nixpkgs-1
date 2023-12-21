From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restman: init at 0.3
Date: Thu, 21 Dec 2023 15:43:36 +0000
Message-ID: <275812.rc1434230429@nixpkgs.nixlore.dev>
In-Reply-To: <275812.rc1434220323@nixpkgs.nixlore.dev>
References: <275812@nixpkgs.nixlore.dev> <275812.rc1434220323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275812#discussion_r1434230429
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restman/package.nix b/pkgs/by-name/re/restman/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +      command = "restman --version";
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "A sleek CLI for streamlined RESTful API testing and management. ";
> +    homepage = "https://github.com/blampe/goat";
> +    license = licenses.gpl3;

fixed in https://github.com/NixOS/nixpkgs/pull/275812/commits/830e8978142303839e8c9155978685842b7ab8dc
