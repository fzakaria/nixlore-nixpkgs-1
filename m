From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] charmcraft: 3.2.2 -> 3.4.2
Date: Tue, 11 Feb 2025 20:15:20 +0000
Message-ID: <381233.rc1951533351@nixpkgs.nixlore.dev>
In-Reply-To: <381233.patch.b4c51dce2cb3@nixpkgs.nixlore.dev>
References: <381233@nixpkgs.nixlore.dev> <381233.patch.b4c51dce2cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381233#discussion_r1951533351
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/charmcraft/package.nix b/pkgs/by-name/ch/charmcraft/package.nix
> @@ -35,6 +35,7 @@ python3Packages.buildPythonApplication rec {
>      humanize
>      jinja2
>      jsonschema
> +    pip

Is pip really required here?
