From: "9R" <9R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant custom component omnik_inverter: init at v2.6.4
Date: Fri, 15 Mar 2024 13:54:22 +0000
Message-ID: <296085.rc1526325249@nixpkgs.nixlore.dev>
In-Reply-To: <296085.rc1526257398@nixpkgs.nixlore.dev>
References: <296085@nixpkgs.nixlore.dev> <296085.rc1526257398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296085#discussion_r1526325249
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/omnik_inverter/default.nix b/pkgs/servers/home-assistant/custom-components/omnik_inverter/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "home-assistant-omnik-inverter";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-O1NxT7u27xLydPqEqH72laU0tlYVrMPo0TwWIVNJ+0Q=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    omnikinverter
> +  ];

makes sense. thx for the input :)
