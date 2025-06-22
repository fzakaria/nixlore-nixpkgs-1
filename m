From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: Add `buildbox` to `dependencies`
Date: Sun, 22 Jun 2025 22:22:31 +0000
Message-ID: <413743.rc2160509554@nixpkgs.nixlore.dev>
In-Reply-To: <413743.rc2160508526@nixpkgs.nixlore.dev>
References: <413743@nixpkgs.nixlore.dev> <413743.rc2160508526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413743#discussion_r2160509554
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -34,26 +34,28 @@ python3Packages.buildPythonApplication rec {
> [...]
> +      click
> +      dulwich
> +      grpcio
> +      jinja2
> +      markupsafe
> +      packaging
> +      pkgs.buildbox
> +      pluginbase

Oh, oops. Thought I removed that! I'll edit.
