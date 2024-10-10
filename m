From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Thu, 10 Oct 2024 17:39:16 +0000
Message-ID: <334482.rc1795854798@nixpkgs.nixlore.dev>
In-Reply-To: <334482.rc1795814860@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.rc1795814860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1795854798
X-GitHub-Login: alyssais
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

That wouldn't work as a URL.  I'd also rather it didn't have a default, as it's too easy to forget to change them if somebody modifies the source code.
