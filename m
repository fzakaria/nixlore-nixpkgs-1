From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container: init at 0.1.0
Date: Sat, 14 Jun 2025 12:53:27 +0000
Message-ID: <415888.rc2146931407@nixpkgs.nixlore.dev>
In-Reply-To: <415888.rc2142123676@nixpkgs.nixlore.dev>
References: <415888@nixpkgs.nixlore.dev> <415888.rc2142123676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415888#discussion_r2146931407
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/container/package.nix b/pkgs/by-name/co/container/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    license = lib.licenses.asl20;
> +    mainProgram = "container";
> +    maintainers = with lib.maintainers; [
> +      xiaoxiangmoe
> +    ];
> +    platforms = [
> +      "aarch64-darwin"
> +    ];

@afh Building from Source is likely to be more involved to get working. I could appreciate getting something imperfect going and then refining later. I would be willing to help (at least as reviewer) a further pull request to build from source.

Rationale could be, that [optimistic merging](http://hintjens.wikidot.com/blog:106) should lead to a better community in the long term.
