From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oink-solver: init at 1.0.0
Date: Fri, 04 Oct 2024 13:04:23 +0000
Message-ID: <345703.rc1787687578@nixpkgs.nixlore.dev>
In-Reply-To: <345703.rc1787599078@nixpkgs.nixlore.dev>
References: <345703@nixpkgs.nixlore.dev> <345703.rc1787599078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345703#discussion_r1787687578
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oi/oink-solver/package.nix b/pkgs/by-name/oi/oink-solver/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  pname = "oink";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "trolando";
> +    repo = pname;
> +    rev = "257d0d088361204449c9bb204b457c2042e26cae";

I'd make an issue upstream asking them to tag (future) releases, as it makes it easier for downstream packaging.

If they don't tag their release in the near future, add a comment linking to that upstream issue in the code, explaining that they haven't tagged a release.
