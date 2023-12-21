From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restman: init at 0.3
Date: Thu, 21 Dec 2023 15:43:31 +0000
Message-ID: <275812.rc1434230289@nixpkgs.nixlore.dev>
In-Reply-To: <275812.rc1434220067@nixpkgs.nixlore.dev>
References: <275812@nixpkgs.nixlore.dev> <275812.rc1434220067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275812#discussion_r1434230289
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restman/package.nix b/pkgs/by-name/re/restman/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +      version = "restman version ${version}";
> +      command = "restman --version";
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "A sleek CLI for streamlined RESTful API testing and management. ";
> +    homepage = "https://github.com/blampe/goat";

yes was from something else i was packaging at the time, fixed in https://github.com/NixOS/nixpkgs/pull/275812/commits/830e8978142303839e8c9155978685842b7ab8dc
