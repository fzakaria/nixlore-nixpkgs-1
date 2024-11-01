From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth-blahaj-theme: init at 1.0.0
Date: Fri, 01 Nov 2024 11:00:43 +0000
Message-ID: <348061.rc1825700843@nixpkgs.nixlore.dev>
In-Reply-To: <348061.patch.78d00070372b@nixpkgs.nixlore.dev>
References: <348061@nixpkgs.nixlore.dev> <348061.patch.78d00070372b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348061#discussion_r1825700843
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plymouth-blahaj-theme/package.nix b/pkgs/by-name/pl/plymouth-blahaj-theme/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ...
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "plymouth-blahaj-theme";
> +  version = "1.0.0";
> +
> +  src = fetchurl {

Please use fetchFromGithub, unless the release tarball significantly differs from the repository content
