From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwmenu: init at 0.2.0
Date: Sat, 31 May 2025 07:33:40 +0000
Message-ID: <412301.rc2117481498@nixpkgs.nixlore.dev>
In-Reply-To: <412301.patch.d0c2fbd21b46@nixpkgs.nixlore.dev>
References: <412301@nixpkgs.nixlore.dev> <412301.patch.d0c2fbd21b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412301#discussion_r2117481498
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iw/iwmenu/package.nix b/pkgs/by-name/iw/iwmenu/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "iwmenu";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "e-tho";
> +    repo = pname;

Where can I find info, why this is undesired? In my experience this pattern is used by thousands of packages.
