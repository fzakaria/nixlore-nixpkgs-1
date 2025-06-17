From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: Add `buildbox` to `dependencies`
Date: Tue, 17 Jun 2025 02:17:40 +0000
Message-ID: <413743.rc2151188708@nixpkgs.nixlore.dev>
In-Reply-To: <413743.patch.b850eb81e214@nixpkgs.nixlore.dev>
References: <413743@nixpkgs.nixlore.dev> <413743.patch.b850eb81e214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413743#discussion_r2151188708
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -41,6 +41,7 @@ python3Packages.buildPythonApplication rec {
>      jinja2
>      markupsafe
>      packaging
> +    pkgs.buildbox

this is not overrideable, please put `[ buildbox ] ++` in front of `with python3Packages;`
