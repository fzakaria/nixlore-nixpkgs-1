From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] huion-switcher: init at 0.5.0
Date: Sun, 13 Apr 2025 04:04:55 +0000
Message-ID: <397629.rc2040886729@nixpkgs.nixlore.dev>
In-Reply-To: <397629.rc2040742395@nixpkgs.nixlore.dev>
References: <397629@nixpkgs.nixlore.dev> <397629.rc2040742395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397629#discussion_r2040886729
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/huion-switcher/package.nix b/pkgs/by-name/hu/huion-switcher/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "huion-switcher";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "whot";
> +    repo = pname;
> +    tag = version;

That would not work, consider: https://github.com/NixOS/nixpkgs/issues/310373
