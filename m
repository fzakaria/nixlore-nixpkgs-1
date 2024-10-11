From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Fri, 11 Oct 2024 09:45:34 +0000
Message-ID: <334482.rc1796711741@nixpkgs.nixlore.dev>
In-Reply-To: <334482.rc1795814860@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.rc1795814860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1796711741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,315 @@
> [...]
> +      type = types.str;
> +      example = "https://github.com/me/my-pr-tracker-fork";
> +
> +      default = "https://git.qyliss.net/pr-tracker";
> +      description = ''
> +        The URL where users can download the program's source code.
> +      '';
> +    };

or cfg.package.homepage

> I'd also rather it didn't have a default

That would be very bad UX for everyone trying to just host the default package to get some load of the hosted instance. I don't know any software from the top of my head which does that, usually the URL is just hardcoded.
