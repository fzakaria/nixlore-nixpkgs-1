From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] charmcraft: 3.2.2 -> 3.4.2
Date: Tue, 11 Feb 2025 20:45:36 +0000
Message-ID: <381233.rc1951577539@nixpkgs.nixlore.dev>
In-Reply-To: <381233.rc1951533351@nixpkgs.nixlore.dev>
References: <381233@nixpkgs.nixlore.dev> <381233.rc1951533351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381233#discussion_r1951577539
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/charmcraft/package.nix b/pkgs/by-name/ch/charmcraft/package.nix
> @@ -35,6 +35,7 @@ python3Packages.buildPythonApplication rec {
>      humanize
>      jinja2
>      jsonschema
> +    pip

Yes, unfortunately so... Charmcraft does a bunch of python packaging stuff at runtime as part of its job, so this is needed.
