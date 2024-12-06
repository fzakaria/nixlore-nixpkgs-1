From: "ajgon" <ajgon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput-three-finger-drag: init at 0.1
Date: Fri, 06 Dec 2024 20:50:05 +0000
Message-ID: <362559.rc1873973899@nixpkgs.nixlore.dev>
In-Reply-To: <362559.rc1873969534@nixpkgs.nixlore.dev>
References: <362559@nixpkgs.nixlore.dev> <362559.rc1873969534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362559#discussion_r1873973899
X-GitHub-Login: ajgon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libinput-three-finger-drag/package.nix b/pkgs/by-name/li/libinput-three-finger-drag/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "libinput-three-finger-drag";
> +  version = "0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "marsqing";
> +    repo = "libinput-three-finger-drag";
> +    rev = "master";

The version tag in the original repository is unfortunately broken. What I can do, is to use commit hash instead of master - does it make more sense here?
