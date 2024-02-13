From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plow: init at 1.3.1
Date: Tue, 13 Feb 2024 19:58:30 +0000
Message-ID: <288643.rc1488506602@nixpkgs.nixlore.dev>
In-Reply-To: <288643.patch.b070866917f7@nixpkgs.nixlore.dev>
References: <288643@nixpkgs.nixlore.dev> <288643.patch.b070866917f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288643#discussion_r1488506602
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5309,6 +5309,11 @@
>      githubId = 848000;
>      name = "éclairevoyant";
>    };
> +  ecklf = {
> +    github = "ecklf";
> +    githubId = 8146736;
> +    name = "Florentin Eckl";
> +  };

Please provide another means of communication, e.g. `email`.
See https://github.com/NixOS/rfcs/pull/167.
