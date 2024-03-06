From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.email-validator: 2.1.0 -> 2.1.1
Date: Wed, 06 Mar 2024 20:10:55 +0000
Message-ID: <293715.rc1515096554@nixpkgs.nixlore.dev>
In-Reply-To: <293715.rc1514523368@nixpkgs.nixlore.dev>
References: <293715@nixpkgs.nixlore.dev> <293715.rc1514523368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293715#discussion_r1515096554
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/email-validator/default.nix b/pkgs/development/python-modules/email-validator/default.nix
> @@ -1,24 +1,25 @@
> [...]
> -    owner = "JoshData";
> -    repo = "python-${pname}";
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-58DuQslADM7glrnlSSP6TtIDTlwuS0/GK8+izatqDxI=";
> +  # Upstream has a bad habit of re-issuing release tarballs and
> +  # force-pushing over public release tags.
> +  # Archive new release tarballs at: https://web.archive.org/save
> +  src = builtins.fetchTarball {

Done.
