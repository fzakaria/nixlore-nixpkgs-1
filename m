From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] heimdall: Bring back the other platforms
Date: Tue, 20 May 2025 10:38:26 +0000
Message-ID: <407464.rc2097626768@nixpkgs.nixlore.dev>
In-Reply-To: <407464.patch.6a293f6a8128@nixpkgs.nixlore.dev>
References: <407464@nixpkgs.nixlore.dev> <407464.patch.6a293f6a8128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407464#discussion_r2097626768
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall/package.nix b/pkgs/by-name/he/heimdall/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  pname = "heimdall${lib.optionalString enableGUI "-gui"}";
> +  version = "2.2.1";
> +
> +  src = fetchFromSourcehut {
> +    owner = "~grimler";
> +    repo = "Heimdall";
> +    rev = "v${version}";
> +    sha256 = "sha256-x+mDTT+oUJ4ffZOmn+UDk3+YE5IevXM8jSxLKhGxXSM=";

please change this to `hash =`
