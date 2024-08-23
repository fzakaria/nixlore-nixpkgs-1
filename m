From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Fri, 23 Aug 2024 13:06:57 +0000
Message-ID: <329721.rc1728941134@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1712971586@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1712971586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1728941134
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    homepage = "https://github.com/apple-oss-distributions/xar";
> +    description = "An easily extensible archive format";
> +    license = lib.licenses.bsd3;
> +    maintainers = lib.attrValues { inherit (lib.maintainers) copumpkin tie; };

Added `lib.teams.darwin.members` to the list of maintainers.
