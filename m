From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Thu, 27 Feb 2025 07:39:31 +0000
Message-ID: <385040.rc1973028585@nixpkgs.nixlore.dev>
In-Reply-To: <385040.rc1971828959@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev> <385040.rc1971828959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r1973028585
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -179,6 +179,17 @@ let
>        "mysql" = "mysql.service";
>      }
>      .${cfg.database.type};
> +
> +  # https://github.com/movim/movim/issues/314

> I think the ticket is worded improperly

Perhaps the best improvement here would be for you to leave a comment asking/clarifying this on that ticket?
