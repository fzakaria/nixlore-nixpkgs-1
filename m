From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.runstats: init at 2.0.0
Date: Mon, 06 Jan 2025 02:01:04 +0000
Message-ID: <371277.rc1903444278@nixpkgs.nixlore.dev>
In-Reply-To: <371277.patch.4a6bc638b034@nixpkgs.nixlore.dev>
References: <371277@nixpkgs.nixlore.dev> <371277.patch.4a6bc638b034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371277#discussion_r1903444278
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/runstats/default.nix b/pkgs/development/python-modules/runstats/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "runstats";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "grantjenks";
> +    repo = "python-runstats";
> +    rev = "v${version}";

rev -> tag
