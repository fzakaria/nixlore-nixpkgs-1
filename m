From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: Add `buildbox` to `dependencies`
Date: Sun, 22 Jun 2025 20:57:43 +0000
Message-ID: <413743.rc2160488926@nixpkgs.nixlore.dev>
In-Reply-To: <413743.rc2151188708@nixpkgs.nixlore.dev>
References: <413743@nixpkgs.nixlore.dev> <413743.rc2151188708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413743#discussion_r2160488926
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -41,6 +41,7 @@ python3Packages.buildPythonApplication rec {
>      jinja2
>      markupsafe
>      packaging
> +    pkgs.buildbox

@pbsds I've fixed this in 0b67044, please re-review :-)
