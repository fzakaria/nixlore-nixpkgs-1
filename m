From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cns11643-kai: init at 0-unstable-2025-01-13
Date: Fri, 21 Mar 2025 07:35:53 +0000
Message-ID: <363429.rc2007014346@nixpkgs.nixlore.dev>
In-Reply-To: <363429.patch.53249b4d4ba2@nixpkgs.nixlore.dev>
References: <363429@nixpkgs.nixlore.dev> <363429.patch.53249b4d4ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363429#discussion_r2007014346
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cns11643-kai/package.nix b/pkgs/by-name/cn/cns11643-kai/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  stdenvNoCC,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "cns11643-kai";
> +  version = "0-unstable-2025-01-13";
> +
> +  src = builtins.fetchGit {

use fetchFromGitHub instead. No builtin fetchers in nixpkgs.
