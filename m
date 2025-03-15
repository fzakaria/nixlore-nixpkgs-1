From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.atopile: init at 0.2.69
Date: Sat, 15 Mar 2025 15:19:50 +0000
Message-ID: <387962.rc1996969824@nixpkgs.nixlore.dev>
In-Reply-To: <387962.patch.a23c97c08005@nixpkgs.nixlore.dev>
References: <387962@nixpkgs.nixlore.dev> <387962.patch.a23c97c08005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387962#discussion_r1996969824
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docopt-subcommands/default.nix b/pkgs/development/python-modules/docopt-subcommands/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  docopt,
> +  pytestCheckHook,
> +  hypothesis,
> +}:
> +
> +buildPythonPackage {
> +  pname = "docopt-subcommands";
> +  version = "4.0.0-unstable-2020-01-06";

Should the commit message reflect the unstable version number?
