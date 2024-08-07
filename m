From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Wed, 07 Aug 2024 00:47:26 +0000
Message-ID: <301350.rc1706250451@nixpkgs.nixlore.dev>
In-Reply-To: <301350.patch.b0b3172fb409@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.patch.b0b3172fb409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1706250451
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-vars/default.nix b/pkgs/build-support/replace-vars/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +      fi
> +    '';
> +
> +  meta = {
> +    description = "terse name replacement based on attrsets";
> +    platforms = lib.platforms.all;
> +    maintainers = [ lib.maintainers.philiptaron ];
> +  };

I'm not sure if it makes sense to have meta information here, because this doesn't describe the function, but rather the output of the function.

And since you're a committer now, the best way to become a maintainer of this is probably to add yourself to `.github/CODEOWNERS` :)
