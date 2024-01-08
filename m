From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] convert elisp packages to melpaBuild
Date: Mon, 08 Jan 2024 10:51:23 +0000
Message-ID: <279195.rc1444441535@nixpkgs.nixlore.dev>
In-Reply-To: <279195.rc1444091880@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev> <279195.rc1444091880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195#discussion_r1444441535
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/yes-no/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/yes-no/default.nix
> @@ -1,19 +1,36 @@
> [...]
> -    url = "https://raw.githubusercontent.com/emacsmirror/emacswiki.org/143bcaeb679a8fa8a548e92a5a9d5c2baff50d9c/yes-no.el";
> -    sha256 = "03w4wfx885y89ckyd5d95n2571nmmzrll6kr0yan3ip2aw28xq3i";
> +  ename = "yes-no";
> +  version = "20240107.122";
> +  src = fetchFromGitHub {
> +    owner = "emacsmirror";
> +    repo = "emacswiki.org";
> +    rev = "02dbe9aa48c735cfcc7e977ea8fe512328666cad";

I am using the most recent commit here, since it is easier (no need for pushing that specific commit) and goes in line with the idea of "track the most recent commit".

Further, it can be more useful in case of someone is interested on other single-file packages from ewiki.
