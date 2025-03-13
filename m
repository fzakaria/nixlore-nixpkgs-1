From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] open-web-calendar: 1.42 -> 1.48
Date: Thu, 13 Mar 2025 09:46:09 +0000
Message-ID: <385801.rc1993143612@nixpkgs.nixlore.dev>
In-Reply-To: <385801.rc1992158276@nixpkgs.nixlore.dev>
References: <385801@nixpkgs.nixlore.dev> <385801.rc1992158276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385801#discussion_r1993143612
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icalendar-compatibility/default.nix b/pkgs/development/python-modules/icalendar-compatibility/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "niccokunzmann";
> +    repo = "icalendar_compatibility";
> +    tag = "v${version}";
> +    hash = "sha256-wb7iXj7iQDUiX3zsdtp64W7TYYHv9ZEdtJjIpvqK90M=";
> +    # hatch-vcs tries to read the current git commit hash

Good to know!
