From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] convert elisp packages to melpaBuild
Date: Sun, 07 Jan 2024 23:23:30 +0000
Message-ID: <279195.rc1444091880@nixpkgs.nixlore.dev>
In-Reply-To: <279195.patch.ac4afd6a613b@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev> <279195.patch.ac4afd6a613b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195#discussion_r1444091880
X-GitHub-Login: jian-lin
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

Using the old commit seems more reasonable to me because `yes-no.el` has not changed since then.
